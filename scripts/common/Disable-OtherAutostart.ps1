<#
.SYNOPSIS
  Disables autostart entries that start another copy of an app (one outside its Scoop folder), the way
  Autoruns does, so that the old copy no longer starts at logon next to the Scoop one.

.DESCRIPTION
  A program used before Scoop often keeps an autostart entry: a shortcut in the Startup folder or a value
  in a Run key that points at an installer's folder, a portable copy in Downloads and so on. After
  'scoop install' that copy would still start at every logon and compete with the Scoop one (for
  Privoxy, over port 8118).

  Manifests call this from pre_install, which runs on 'scoop install' and on 'scoop update'. Entries whose
  target is the given executable outside the app's Scoop folder are disabled; entries that point into the
  Scoop folder (an autostart the user set up for the Scoop copy) are left alone.

  Disabling follows Autoruns, so the entries show up there unchecked and can be turned back on with one
  click:
    - a shortcut in a Startup folder moves into that folder's 'AutorunsDisabled' subfolder;
    - a Run value moves into the Run key's 'AutorunsDisabled' subkey, with its name, type and data.

  The user's Startup folder and HKCU are always handled. The all-users Startup folder and HKLM need an
  elevated shell; without one, the result says what is left and how to disable it by hand.

.PARAMETER ExeName
  The app's executable file name, e.g. 'privoxy.exe'. Compared case-insensitively with the file name of
  each entry's target.

.PARAMETER AppRoot
  The app's folder under Scoop, e.g. %USERPROFILE%\scoop\apps\Privoxy (the parent of $dir). Entries whose
  target lies inside it are kept.

.OUTPUTS
  PSCustomObject with Disabled (bool) and Message (string), one per entry found; the user's profile folder
  is shown as %USERPROFILE%. No output means no other copy starts at logon.

.EXAMPLE
  & .\scripts\common\Disable-OtherAutostart.ps1 -ExeName privoxy.exe -AppRoot (Split-Path $dir)
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [string] $ExeName,

  [Parameter(Mandatory)]
  [string] $AppRoot
)

$disabledName = 'AutorunsDisabled'
$root = $AppRoot.TrimEnd('\') + '\'
$targetName = $ExeName
# Same keys as Remove-AppHooks.ps1; HKLM's 32-bit view is opened by its WOW6432Node path.
$runKeys = @(
  @{ Hive = [Microsoft.Win32.RegistryHive]::CurrentUser; Path = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Run' }
  @{ Hive = [Microsoft.Win32.RegistryHive]::LocalMachine; Path = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Run' }
  @{ Hive = [Microsoft.Win32.RegistryHive]::LocalMachine; Path = 'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run' }
)
$startupFolders = @(
  [Environment]::GetFolderPath('Startup')
  [Environment]::GetFolderPath('CommonStartup')
)

<#
.SYNOPSIS
  Hides the user's profile folder in text that is shown to the user.
#>
function Get-ShownText([string] $Text) {
  if (-not $env:USERPROFILE) { return $Text }
  $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Tells whether a target path is another copy of the app: the executable, but outside its Scoop folder.
#>
function Test-OtherCopy([string] $Target) {
  if (-not $Target) { return $false }
  $expanded = [Environment]::ExpandEnvironmentVariables($Target)
  $parts = $expanded -split '[\\/]'
  # A bare 'privoxy.exe' is found through PATH, which may well be Scoop's own shim: leave it alone.
  if ($parts.Count -lt 2) { return $false }
  if ($parts[-1] -ne $targetName) { return $false }
  $expanded.IndexOf($root, [StringComparison]::OrdinalIgnoreCase) -lt 0
}

<#
.SYNOPSIS
  Takes the executable out of a command line from a Run value.
.OUTPUTS
  System.String: the quoted path, or else everything up to the first '.exe', or else the first word.
#>
function Get-CommandTarget([string] $Command) {
  $trimmed = $Command.Trim()
  if ($trimmed -match '^"([^"]+)"') { return $Matches[1] }
  if ($trimmed -match '^(.+?\.exe)(\s|$)') { return $Matches[1] }
  ($trimmed -split '\s+', 2)[0]
}

<#
.SYNOPSIS
  Gives a path in a folder that is not taken yet: 'name.lnk', then 'name (2).lnk' and so on.
#>
function Get-FreePath([string] $Folder, [string] $FileName) {
  $candidate = Join-Path $Folder $FileName
  $stem = [IO.Path]::GetFileNameWithoutExtension($FileName)
  $extension = [IO.Path]::GetExtension($FileName)
  for ($n = 2; Test-Path -LiteralPath $candidate; $n++) {
    $candidate = Join-Path $Folder "$stem ($n)$extension"
  }
  $candidate
}

<#
.SYNOPSIS
  Runs one change and describes the outcome.
.PARAMETER Disable
  The change; it must throw on failure.
.PARAMETER What
  The entry, for the messages.
.PARAMETER ByHand
  How to disable the entry when the change fails.
#>
function Invoke-Disable([scriptblock] $Disable, [string] $What, [string] $ByHand) {
  try {
    & $Disable
    [PSCustomObject]@{ Disabled = $true; Message = "Disabled $What (re-enable it in Autoruns)." }
  } catch {
    [PSCustomObject]@{ Disabled = $false; Message = "Left enabled: $What. $ByHand" }
  }
}

$shell = New-Object -ComObject WScript.Shell
foreach ($folder in $startupFolders) {
  if (-not $folder -or -not (Test-Path -LiteralPath $folder -PathType Container)) { continue }
  foreach ($link in Get-ChildItem -LiteralPath $folder -Filter '*.lnk' -File -ErrorAction SilentlyContinue) {
    $target = $shell.CreateShortcut($link.FullName).TargetPath
    if (-not (Test-OtherCopy $target)) { continue }
    $source = $link.FullName
    $destination = Join-Path $folder $disabledName
    # Worked out here: a closure from GetNewClosure() cannot see this script's functions.
    $movedTo = Get-FreePath $destination $link.Name
    Invoke-Disable `
      -Disable {
        New-Item -Path $destination -ItemType Directory -Force -ErrorAction Stop | Out-Null
        Move-Item -LiteralPath $source -Destination $movedTo -ErrorAction Stop
      }.GetNewClosure() `
      -What "startup shortcut '$(Get-ShownText $source)' to $(Get-ShownText $target)" `
      -ByHand "Run Autoruns as administrator and uncheck it, or move the shortcut into '$disabledName' next to it."
  }
}

foreach ($run in $runKeys) {
  $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($run.Hive, [Microsoft.Win32.RegistryView]::Registry64)
  $key = $base.OpenSubKey($run.Path)
  if (-not $key) { continue }
  $shownKey = "$(if ($run.Hive -eq 'CurrentUser') { 'HKCU' } else { 'HKLM' })\$($run.Path)"
  foreach ($name in $key.GetValueNames()) {
    $command = [string]$key.GetValue($name, $null, 'DoNotExpandEnvironmentNames')
    $target = Get-CommandTarget $command
    if (-not (Test-OtherCopy $target)) { continue }
    $hive = $run.Hive
    $path = $run.Path
    Invoke-Disable `
      -Disable {
        $writable = [Microsoft.Win32.RegistryKey]::OpenBaseKey($hive, [Microsoft.Win32.RegistryView]::Registry64).OpenSubKey($path, $true)
        if (-not $writable) { throw "Cannot open $path for writing." }
        $kind = $writable.GetValueKind($name)
        $data = $writable.GetValue($name, $null, 'DoNotExpandEnvironmentNames')
        $disabled = $writable.CreateSubKey($disabledName)
        $disabled.SetValue($name, $data, $kind)
        $disabled.Close()
        $writable.DeleteValue($name)
        $writable.Close()
      }.GetNewClosure() `
      -What "autostart entry '$name' ($(Get-ShownText $command)) in $shownKey" `
      -ByHand 'Run Autoruns as administrator and uncheck it, or turn it off in Task Manager > Startup apps.'
  }
  $key.Close()
}
