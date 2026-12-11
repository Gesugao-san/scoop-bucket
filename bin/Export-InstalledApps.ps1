#Requires -Version 5.1
#Requires -PSEdition Desktop
<#
.SYNOPSIS
  Writes a list of every installed program on this Windows to a CSV file, to plan moving them to Scoop.

.DESCRIPTION
  Collects what Windows and the package managers know as installed:

  - desktop programs from the Uninstall keys in the registry: machine-wide (64-bit and 32-bit views) and for
    the current user, the same list as Settings > Apps and Bulk Crap Uninstaller show; Windows updates and
    components that hide themselves (SystemComponent, a parent key) are left out unless -IncludeHidden;
  - Microsoft Store and other MSIX apps of the current user (Get-AppxPackage), without framework packages;
  - Scoop, Chocolatey and winget packages, when those are installed;
  - and, as the first row, Windows itself: edition, version with build, release, architecture, install date.

  The result goes to Installed-Apps-<computer>-<date>.csv on the desktop (separator ';', UTF-8 with BOM, so
  Excel opens it in Cyrillic too), and a short summary is printed. It only reads; nothing is changed.

  Runs in Windows PowerShell 5.1 (Windows 10, 11, Server 2016 and later; Windows 7, 8.1 and Server
  2008 R2 to 2012 R2 with WMF 5.1). The Appx module behind Get-AppxPackage fails in PowerShell 7 on some
  systems. For Windows XP to 11 without PowerShell 5.1, use Export-InstalledApps-Legacy.cmd.

.PARAMETER Path
  Where to write the CSV file. Default: the desktop.

.PARAMETER IncludeHidden
  Also list system components and updates that Settings > Apps hides.

.EXAMPLE
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Export-InstalledApps.ps1

.EXAMPLE
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Export-InstalledApps.ps1 -IncludeHidden -Path D:\apps.csv

.EXAMPLE
  powershell -NoP -EP Bypass -C "[Net.ServicePointManager]::SecurityProtocol=3072;$f=$env:TEMP+'\eia.ps1';iwr https://raw.githubusercontent.com/ges4/bucket/main/bin/Export-InstalledApps.ps1 -OutFile $f -UseB;& $f;pause"

  Downloads this script from the bucket to %TEMP% and runs it, without sending the file: paste the line into
  Win+R. TLS 1.2 is turned on for Windows 7 and 8.1; the execution policy is bypassed for this process only.

.NOTES
  Part of the gesu Scoop bucket: https://github.com/ges4/bucket (docs/export-apps.md).
  Run it as the user whose programs you want: per-user programs and Store apps are read for the current
  user only. An elevated shell is not needed.
#>
[CmdletBinding()]
param(
  [string] $Path,
  [switch] $IncludeHidden
)

$ErrorActionPreference = 'Stop'

<#
.SYNOPSIS
  Reads one Uninstall key in one registry view and returns its programs.
#>
function Get-UninstallEntry {
  param(
    [Microsoft.Win32.RegistryHive] $Hive,
    [Microsoft.Win32.RegistryView] $View,
    [string] $Scope,
    [string] $Arch
  )
  $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($Hive, $View)
  $root = $base.OpenSubKey('SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall')
  if (!$root) { return }
  foreach ($name in $root.GetSubKeyNames()) {
    $key = $root.OpenSubKey($name)
    if (!$key) { continue }
    $displayName = $key.GetValue('DisplayName')
    # Entries without a name are not shown anywhere; components and updates hide themselves.
    if (!$displayName) { continue }
    $hidden = ($key.GetValue('SystemComponent') -eq 1) -or $key.GetValue('ParentKeyName') -or $key.GetValue('ReleaseType')
    if ($hidden -and !$IncludeHidden) { continue }
    [PSCustomObject]@{
      Source          = 'Registry'
      Name            = $displayName
      Version         = $key.GetValue('DisplayVersion')
      Publisher       = $key.GetValue('Publisher')
      InstallDate     = $key.GetValue('InstallDate')
      Scope           = $Scope
      Arch            = $Arch
      InstallLocation = $key.GetValue('InstallLocation')
      UninstallString = $key.GetValue('UninstallString')
      Id              = $name
      Hidden          = [bool]$hidden
    }
  }
}

<#
.SYNOPSIS
  Returns the packages of a command-line package manager, if it is installed.
#>
function Get-ManagerPackage {
  param([string] $Manager)
  switch ($Manager) {
    'Scoop' {
      if (!(Get-Command scoop -ErrorAction SilentlyContinue)) { return }
      foreach ($global in $false, $true) {
        $root = if ($global) { "$env:ProgramData\scoop\apps" } else { "$env:USERPROFILE\scoop\apps" }
        if ($env:SCOOP -and !$global) { $root = "$env:SCOOP\apps" }
        if ($env:SCOOP_GLOBAL -and $global) { $root = "$env:SCOOP_GLOBAL\apps" }
        Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | ForEach-Object {
          # Scoop 0.6 (September 2026) prefixes these with scoop-; older Scoop does not.
          $appDir = $_.FullName
          $install = @('scoop-install.json', 'install.json') | ForEach-Object { Join-Path $appDir "current\$_" } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
          $manifest = @('scoop-manifest.json', 'manifest.json') | ForEach-Object { Join-Path $appDir "current\$_" } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
          $info = if ($install) { Get-Content -LiteralPath $install -Raw | ConvertFrom-Json } else { $null }
          $man = if ($manifest) { Get-Content -LiteralPath $manifest -Raw | ConvertFrom-Json } else { $null }
          [PSCustomObject]@{
            Source = 'Scoop'; Name = $_.Name; Version = $man.version; Publisher = $info.bucket; InstallDate = ''
            Scope = $(if ($global) { 'Machine' } else { 'User' }); Arch = $info.architecture
            InstallLocation = ''; UninstallString = "scoop uninstall $(if ($global) { '-g ' })$($_.Name)"; Id = $_.Name; Hidden = $false
          }
        }
      }
    }
    'Chocolatey' {
      if (!(Get-Command choco -ErrorAction SilentlyContinue)) { return }
      & choco list --limit-output 2>$null | ForEach-Object {
        $id, $version = $_ -split '\|', 2
        if (!$id) { return }
        [PSCustomObject]@{
          Source = 'Chocolatey'; Name = $id; Version = $version; Publisher = ''; InstallDate = ''
          Scope = 'Machine'; Arch = ''; InstallLocation = ''; UninstallString = "choco uninstall $id"; Id = $id; Hidden = $false
        }
      }
    }
    'winget' {
      if (!(Get-Command winget -ErrorAction SilentlyContinue)) { return }
      # winget's table is meant for people; its export is machine-readable: package IDs with their source.
      $json = Join-Path $env:TEMP "winget-export-$PID.json"
      & winget export --output $json --include-versions --accept-source-agreements --disable-interactivity 2>$null | Out-Null
      if (!(Test-Path -LiteralPath $json)) { return }
      $data = Get-Content -LiteralPath $json -Raw | ConvertFrom-Json
      Remove-Item -LiteralPath $json -Force
      foreach ($source in $data.Sources) {
        foreach ($package in $source.Packages) {
          [PSCustomObject]@{
            Source = 'winget'; Name = $package.PackageIdentifier; Version = $package.Version; Publisher = $source.SourceDetails.Name
            InstallDate = ''; Scope = ''; Arch = ''; InstallLocation = ''; UninstallString = "winget uninstall --id $($package.PackageIdentifier) -e"
            Id = $package.PackageIdentifier; Hidden = $false
          }
        }
      }
    }
  }
}

if (!$Path) {
  $Path = Join-Path ([Environment]::GetFolderPath('Desktop')) ("Installed-Apps-{0}-{1:yyyy-MM-dd}.csv" -f $env:COMPUTERNAME, (Get-Date))
}

$is64 = [Environment]::Is64BitOperatingSystem
$views = if ($is64) { @(@{ View = 'Registry64'; Arch = '64-bit' }, @{ View = 'Registry32'; Arch = '32-bit' }) } else { @(@{ View = 'Registry32'; Arch = '32-bit' }) }

Write-Host 'Reading installed programs...'
$apps = New-Object System.Collections.Generic.List[object]

# The first row describes Windows itself: edition, version with build and update revision, release or service
# pack, architecture, install date and edition ID, so a list can be matched with its machine later.
$os = Get-CimInstance -ClassName Win32_OperatingSystem
$cv = Get-ItemProperty -LiteralPath 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -ErrorAction SilentlyContinue
$build = if ($cv.UBR) { "$($os.Version).$($cv.UBR)" } else { $os.Version }
$release = @($cv.DisplayVersion, $cv.ReleaseId, $os.CSDVersion) | Where-Object { $_ } | Select-Object -First 1
$apps.Add([PSCustomObject]@{
  Source = 'OS'; Name = $os.Caption; Version = $build; Publisher = $os.Manufacturer
  InstallDate = $os.InstallDate.ToString('yyyyMMdd'); Scope = 'Machine'; Arch = $os.OSArchitecture
  InstallLocation = $os.WindowsDirectory; UninstallString = ''
  Id = (@($cv.EditionID, $release, "language $($os.OSLanguage)") | Where-Object { $_ }) -join ', '; Hidden = $false
})

foreach ($v in $views) {
  Get-UninstallEntry -Hive LocalMachine -View $v.View -Scope 'Machine' -Arch $v.Arch | ForEach-Object { $apps.Add($_) }
}
# Per-user programs have one Uninstall key, whatever their bitness.
Get-UninstallEntry -Hive CurrentUser -View Default -Scope 'User' -Arch '' | ForEach-Object { $apps.Add($_) }

Write-Host 'Reading Store apps...'
try {
  Get-AppxPackage -ErrorAction Stop | Where-Object { !$_.IsFramework -and $_.SignatureKind -ne 'System' -or $IncludeHidden } | ForEach-Object {
    $apps.Add([PSCustomObject]@{
      Source = 'Store'; Name = $_.Name; Version = $_.Version; Publisher = $_.Publisher; InstallDate = ''
      Scope = 'User'; Arch = "$($_.Architecture)"; InstallLocation = $_.InstallLocation
      UninstallString = "Remove-AppxPackage $($_.PackageFullName)"; Id = $_.PackageFamilyName; Hidden = $_.SignatureKind -eq 'System'
    })
  }
} catch {
  Write-Warning "Store apps could not be read: $($_.Exception.Message)"
}

foreach ($manager in 'Scoop', 'Chocolatey', 'winget') {
  Write-Host "Reading $manager packages..."
  try { Get-ManagerPackage -Manager $manager | ForEach-Object { $apps.Add($_) } } catch { Write-Warning "$manager packages could not be read: $($_.Exception.Message)" }
}

# Windows first, then the rest by source and name.
$sorted = @($apps | Where-Object Source -eq 'OS') + @($apps | Where-Object Source -ne 'OS' | Sort-Object -Property Source, Name, Arch -Unique)
$sorted | Select-Object Source, Name, Version, Publisher, InstallDate, Scope, Arch, InstallLocation, UninstallString, Id, Hidden |
  Export-Csv -LiteralPath $Path -Delimiter ';' -NoTypeInformation -Encoding UTF8

Write-Host ''
Write-Host "$($os.Caption) $build$(if ($release) { " ($release)" }), $($os.OSArchitecture), $env:COMPUTERNAME"
$sorted | Group-Object -Property Source | ForEach-Object { Write-Host ("  {0,-10} {1}" -f $_.Name, $_.Count) }
Write-Host "Saved to $($Path -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%')"
