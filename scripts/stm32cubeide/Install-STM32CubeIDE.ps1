<#
.SYNOPSIS
  Finds the STM32CubeIDE installer that the user downloaded from st.com and unpacks it, for the
  STM32CubeIDE package of the gesu Scoop bucket.

.DESCRIPTION
  STMicroelectronics gives STM32CubeIDE out only to signed-in myST users (or by an e-mailed link), so
  Scoop cannot download it. The user downloads the Windows zip from st.com; this script looks for it in
  the Downloads folder and in Scoop's cache, newest first, by its name and version:

    en.st-stm32cubeide_<version>_<build>_<date>_<time>_x86_64.exe.zip   (names up to 2.2.0)
    stm32cubeide_<version>-Win-x86_64.exe.zip                         (newer names)
    the .exe inside such a zip, if it was unpacked already

  A copy saved twice by the browser ("... (1).zip") counts too; Linux and macOS downloads do not.

  Check action: returns the path of the file found, or throws a message that says what to download.

  Install action: also checks that the installer is Authenticode-signed by STMicroelectronics, then
  unpacks it with Scoop's 7-Zip helper: the zip, then the NSIS installer inside it. ST's installer
  itself never runs, so nothing is written to the registry and no driver is installed. The folder
  with stm32cubeide.exe goes into the destination (the app folder); everything else the installer
  carries (the setups of the ST-LINK and SEGGER J-Link drivers) goes into its 'setup' subfolder.
  The downloaded file is only read: it stays where it is.

  Runs inside Scoop's hooks and uses Scoop's Expand-7zipArchive there. Paths in messages show
  %USERPROFILE% instead of the user's profile folder.

.PARAMETER Action
  'Check' (find the file, used before 'scoop update' removes anything) or 'Install'.

.PARAMETER Version
  The STM32CubeIDE version to look for, as in the manifest (2.3.0).

.PARAMETER Destination
  The app folder to unpack into. Install only.

.PARAMETER SearchPath
  Folders to search instead of the Downloads folder and Scoop's cache. For tests.

.OUTPUTS
  Check: the path of the file found. Install: short status lines for the user.

.EXAMPLE
  .\Install-STM32CubeIDE.ps1 -Action Check -Version 2.3.0

.EXAMPLE
  .\Install-STM32CubeIDE.ps1 -Action Install -Version 2.3.0 -Destination "$dir"
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [ValidateSet('Check', 'Install')]
  [string] $Action,

  [Parameter(Mandatory)]
  [ValidatePattern('^\d+(\.\d+)+$')]
  [string] $Version,

  [string] $Destination,

  [string[]] $SearchPath
)

$downloadPage = 'https://www.st.com/en/development-tools/stm32cubeide.html'

<#
.SYNOPSIS
  Replaces the user's profile folder in a message with %USERPROFILE% (see docs/conventions.md).
#>
function Hide-Profile([string] $Text) {
  if (!$env:USERPROFILE) { return $Text }
  return $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Returns the Downloads folder: the known folder from the registry, since users can move it.
#>
function Get-DownloadsFolder {
  $key = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders'
  try {
    $value = Get-ItemPropertyValue -Path $key -Name '{374DE290-123F-4565-9164-39C4925E467B}' -ErrorAction Stop
    return [Environment]::ExpandEnvironmentVariables($value)
  } catch {
    return Join-Path $env:USERPROFILE 'Downloads'
  }
}

<#
.SYNOPSIS
  Returns the folders to search: -SearchPath, or the Downloads folder and Scoop's cache.
#>
function Get-SearchFolder {
  if ($SearchPath) { return $SearchPath }
  $folders = @(Get-DownloadsFolder)
  # $cachedir is Scoop's global variable; it is missing when the script runs outside Scoop.
  $scoopCache = Get-Variable -Name cachedir -ValueOnly -ErrorAction SilentlyContinue
  if ($scoopCache) { $folders += $scoopCache }
  return $folders
}

<#
.SYNOPSIS
  Returns every Windows STM32CubeIDE download in the search folders, newest first.
.PARAMETER AnyVersion
  Matches every version instead of -Version; used to name what was found instead.
#>
function Find-Setup([switch] $AnyVersion) {
  $versionPattern = if ($AnyVersion) { '\d+(?:\.\d+)+' } else { [regex]::Escape($Version) }
  # Name, version, then a Windows zip (".exe" or "-win-" before ".zip") or the unpacked .exe.
  $pattern = '^(?:en\.)?(?:st-)?stm32cubeide_' + $versionPattern + '[_-].*(?:(?:\.exe|-win-).*\.zip|\.exe)$'
  $found = foreach ($folder in (Get-SearchFolder | Select-Object -Unique)) {
    if (!(Test-Path -LiteralPath $folder -PathType Container)) { continue }
    Get-ChildItem -LiteralPath $folder -File | Where-Object { $_.Name -match $pattern }
  }
  return @($found | Sort-Object -Property LastWriteTime -Descending)
}

<#
.SYNOPSIS
  Returns the download for -Version, or throws a message that says what to download and where.
#>
function Get-Setup {
  $setup = Find-Setup | Select-Object -First 1
  if ($setup) { return $setup }

  $folders = (Get-SearchFolder | ForEach-Object { "'$(Hide-Profile $_)'" }) -join ' or '
  $message = "The STM32CubeIDE $Version installer for Windows is not downloaded yet. ST gives it out only to " +
    "signed-in myST users, so Scoop cannot download it. Download STM32CubeIDE-Win $Version from " +
    "$downloadPage (Get Software), leave the zip in $folders, and run the command again."
  # Name other versions found, e.g. a newer download than the bucket knows yet.
  $others = @(Find-Setup -AnyVersion | ForEach-Object { $_.Name } | Select-Object -Unique)
  if ($others) {
    $message += " Found only other versions: $($others -join ', '). The bucket expects $Version" +
      " ('scoop update' updates the bucket; 'scoop install gesu/STM32CubeIDE@<version>' installs another version)."
  }
  throw $message
}

<#
.SYNOPSIS
  Throws unless the installer is Authenticode-signed by STMicroelectronics and the signature is valid.
.PARAMETER Path
  The installer (.exe), possibly unpacked from the download into a temporary folder.
.PARAMETER Download
  The file the user downloaded, named in the message.
#>
function Assert-StSignature([string] $Path, [string] $Download) {
  $signature = Get-AuthenticodeSignature -LiteralPath $Path
  $signer = if ($signature.SignerCertificate) { $signature.SignerCertificate.Subject } else { 'nobody' }
  if ($signature.Status -ne 'Valid' -or $signer -notmatch '(^|,\s*)O="?STMicroelectronics') {
    throw "The installer in '$(Hide-Profile $Download)' is not signed by STMicroelectronics " +
      "(status: $($signature.Status), signer: $signer). Delete it and download it again from $downloadPage."
  }
}

<#
.SYNOPSIS
  Unpacks the download into the destination; returns status lines.
#>
function Install-Setup {
  if (!$Destination) { throw 'Install needs -Destination (the app folder).' }
  $setup = Get-Setup
  "Using '$(Hide-Profile $setup.FullName)' ($([math]::Round($setup.Length / 1MB)) MB)."

  # Unpack inside the app folder (same drive, so the moves below are renames); removed in any case.
  $work = Join-Path $Destination '_unpack'
  Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
  New-Item -ItemType Directory -Path $work -Force | Out-Null
  try {
    $installer = $setup
    if ($setup.Extension -eq '.zip') {
      $zipDir = Join-Path $work 'zip'
      Expand-7zipArchive -Path $setup.FullName -DestinationPath $zipDir
      $installer = Get-ChildItem -LiteralPath $zipDir -Filter '*.exe' -File -Recurse | Select-Object -First 1
      if (!$installer) { throw "There is no installer (.exe) in '$(Hide-Profile $setup.FullName)'." }
    }
    Assert-StSignature -Path $installer.FullName -Download $setup.FullName

    # 7-Zip reads NSIS installers; the IDE is the folder that holds stm32cubeide.exe.
    $payload = Join-Path $work 'nsis'
    Expand-7zipArchive -Path $installer.FullName -DestinationPath $payload
    $launcher = Get-ChildItem -LiteralPath $payload -Filter 'stm32cubeide.exe' -File -Recurse | Select-Object -First 1
    if (!$launcher) { throw "There is no stm32cubeide.exe in '$($installer.Name)'; ST may have changed the installer." }
    $ideDir = $launcher.Directory.FullName
    Get-ChildItem -LiteralPath $ideDir -Force | Move-Item -Destination $Destination -Force
    Remove-Item -LiteralPath $ideDir -Recurse -Force

    # Whatever else the installer carries (driver setups) is kept for the user to run by hand.
    $rest = @(Get-ChildItem -LiteralPath $payload -Force)
    if ($rest) {
      $setupDir = Join-Path $Destination 'setup'
      New-Item -ItemType Directory -Path $setupDir -Force | Out-Null
      $rest | Move-Item -Destination $setupDir -Force
      $driverSetups = @(Get-ChildItem -LiteralPath $setupDir -Include '*.exe', '*.msi' -File -Recurse |
          Where-Object { $_.Name -notmatch '^uninst' } |
          ForEach-Object { $_.FullName.Substring($setupDir.Length + 1) })
      if ($driverSetups) {
        "Setups from ST's installer, not run (in the app folder's 'setup' subfolder): $($driverSetups -join ', ')."
      }
    }
  } finally {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
  }
  "STM32CubeIDE $Version unpacked. You can delete '$(Hide-Profile $setup.FullName)' (keep it to reinstall this version)."
}

# Command table instead of if/else per action.
$actions = @{
  'Check'   = { (Get-Setup).FullName }
  'Install' = { Install-Setup }
}
& $actions[$Action]
