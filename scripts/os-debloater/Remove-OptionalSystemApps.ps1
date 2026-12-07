<#
.SYNOPSIS
  Removes optional Windows system apps that Windows marks as non-removable,
  and known unwanted desktop programs with their leftovers.

.DESCRIPTION
  Packages under %SystemRoot%\SystemApps refuse a normal uninstall with
  0x80073CFA ("This app is part of Windows and cannot be uninstalled on a
  per-user basis"), so BCU and Remove-AppxPackage both fail on them.

  For each package this script:
    1. creates an EndOfLife key for every user profile and for SYSTEM
       (HKLM\...\Appx\AppxAllUserStore\EndOfLife\<SID>\<PackageFullName>),
       which lets Remove-AppxPackage go through;
    2. creates a Deprovisioned key (...\Deprovisioned\<PackageFamilyName>),
       so new user profiles do not get the package back;
    3. removes the package for all users;
    4. deletes the EndOfLife keys again, so they do not block a later
       re-install of the same version.

  The package files in SystemApps stay on disk; Windows owns them.
  -Undo removes the Deprovisioned keys and registers the packages again
  from their AppxManifest.xml.

  Desktop programs (the $Programs list) are removed with their own silent
  uninstaller, after the script has stopped their processes and removed
  services and drivers that point into the program folder. Afterwards it
  removes scheduled tasks and Run entries that point there, and the folder
  itself. The uninstall key's Publisher must match, so a reused GUID does
  not hit some other program. -Undo can not bring these back.

  Not supported by Microsoft. A cumulative update can bring the packages
  back; run the script again then. Make a restore point first.

.PARAMETER Undo
  Restore the packages: remove the Deprovisioned keys and register the
  packages again for the current user.

.PARAMETER Only
  Names from either list to process instead of the whole list, for
  example -Only Microsoft.ECApp or -Only MusicPlug.

.EXAMPLE
  .\Remove-OptionalSystemApps.ps1 -WhatIf
  Shows what would be removed, changes nothing.

.EXAMPLE
  .\Remove-OptionalSystemApps.ps1
  Removes every package on the list, asking before each one.

.EXAMPLE
  .\Remove-OptionalSystemApps.ps1 -Confirm:$false
  Removes every package on the list without asking.

.EXAMPLE
  .\Remove-OptionalSystemApps.ps1 -Undo
  Brings the packages back.
#>
#Requires -RunAsAdministrator
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
  [switch] $Undo,
  [string[]] $Only
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Windows PowerShell 5.1 sets the Appx aliases on first use, and -WhatIf
# would reach those Set-Alias calls and print them; load the module up front
# with -WhatIf switched off (Import-Module has no -WhatIf parameter of its own).
& {
  $WhatIfPreference = $false
  Import-Module Appx -ErrorAction SilentlyContinue
}

# Package name -> display name. Only apps nothing else depends on.
$Apps = [ordered]@{
  'Microsoft.XboxGameCallableUI'              = 'Xbox Game UI'
  'Microsoft.Windows.SecureAssessmentBrowser' = 'Take a Test'
  'Windows.CBSPreview'                        = 'Windows Barcode Preview'
  'Microsoft.ECApp'                           = 'Eye Control'
  'Microsoft.Windows.NarratorQuickStart'      = 'Narrator QuickStart'
  'Microsoft.Windows.ParentalControls'        = 'Microsoft Family Safety'
  'Microsoft.Windows.AssignedAccessLockApp'   = 'Assigned Access Lock app'
}

# Desktop programs: list name -> uninstall key name, expected Publisher,
# process names to stop. Only programs that come bundled, not chosen.
$Programs = [ordered]@{
  # "Music" 1.0.0.0 by "MusicPlug" (OcySoftware), Inno Setup. Sensor widget
  # that ships the WinRing0 driver renamed to OpenHardwareMonitorServer.sys,
  # a known vulnerable driver (Defender: HackTool:Win32/Winring0).
  'MusicPlug' = @{
    Title     = 'Music (MusicPlug)'
    Key       = '{E3C5D9A1-2B8F-4C3A-9D7E-6F1A4B9C2D8E}_is1'
    Publisher = 'MusicPlug'
    Processes = @('MusicPlug', 'OpenHardwareMonitorServer', 'OpenHardwareMonitorServer.vshost')
  }
}

$UninstallRoots = @(
  'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall'
  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
)

$StoreKey = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore'
$EolKey = "$StoreKey\EndOfLife"
$DeprovKey = "$StoreKey\Deprovisioned"

<#
.SYNOPSIS
  Replaces the user profile path with %USERPROFILE% for output.
#>
function Hide-Profile([string] $Text) {
  return $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Returns SIDs of all local user profiles plus SYSTEM.
#>
function Get-ProfileSid {
  $list = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList'
  $sids = Get-ChildItem $list | Select-Object -ExpandProperty PSChildName |
    Where-Object { $_ -like 'S-1-5-21-*' }
  return @('S-1-5-18') + @($sids)
}

<#
.SYNOPSIS
  Finds the installed package for a name, or $null.
#>
function Find-Package([string] $Name) {
  return Get-AppxPackage -AllUsers -Name $Name -ErrorAction SilentlyContinue |
    Select-Object -First 1
}

<#
.SYNOPSIS
  Removes a package for all users; if Windows refuses that (0x80070032 on
  some builds), removes it for each user that has it, one by one.
#>
function Remove-PackageEverywhere($Pkg) {
  try {
    Remove-AppxPackage -Package $Pkg.PackageFullName -AllUsers
    return
  }
  catch {
    Write-Verbose "All users at once failed, trying each user: $($_.Exception.Message)"
  }
  # SYSTEM holds the staged copy in SystemApps; -Undo registers from it.
  $sids = $Pkg.PackageUserInformation | ForEach-Object { $_.UserSecurityId.Sid } |
    Where-Object { $_ -and $_ -ne 'S-1-5-18' }
  if (-not $sids) { throw 'No user has the package installed, and removal for all users failed.' }
  $failed = 0
  foreach ($sid in $sids) {
    try {
      Remove-AppxPackage -Package $Pkg.PackageFullName -User $sid
    }
    catch {
      $failed++
      Write-Warning "  user $sid - $(Hide-Profile $_.Exception.Message)"
    }
  }
  if ($failed -eq @($sids).Count) { throw 'Removal failed for every user.' }
}

<#
.SYNOPSIS
  Removes one package through EndOfLife keys.
#>
function Remove-SystemApp([string] $Name, [string] $Title) {
  $pkg = Find-Package $Name
  if (-not $pkg) {
    Write-Host "skip   $Title - not installed"
    return
  }
  if (-not $PSCmdlet.ShouldProcess($pkg.PackageFullName, 'Remove')) { return }

  # Users listed on the package can be missing from ProfileList (a deleted
  # account); without their own EndOfLife key Windows refuses with 0x80073CFA.
  $pkgSids = $pkg.PackageUserInformation | ForEach-Object { $_.UserSecurityId.Sid } |
    Where-Object { $_ }
  $eolPaths = @(Get-ProfileSid) + @($pkgSids) | Sort-Object -Unique |
    ForEach-Object { "$EolKey\$_\$($pkg.PackageFullName)" }
  try {
    $eolPaths | ForEach-Object { New-Item $_ -Force | Out-Null }
    New-Item "$DeprovKey\$($pkg.PackageFamilyName)" -Force | Out-Null
    Remove-PackageEverywhere $pkg
    Write-Host "ok     $Title"
  }
  catch {
    Write-Warning "failed $Title - $(Hide-Profile $_.Exception.Message)"
  }
  finally {
    # Left behind, these keys block installing this version again.
    $eolPaths | Where-Object { Test-Path $_ } | ForEach-Object { Remove-Item $_ -Force }
  }
}

<#
.SYNOPSIS
  Brings one package back from its manifest in SystemApps.
#>
function Restore-SystemApp([string] $Name, [string] $Title) {
  $deprov = Get-ChildItem $DeprovKey -ErrorAction SilentlyContinue |
    Where-Object { $_.PSChildName -like "${Name}_*" }
  $manifest = Get-ChildItem "$env:SystemRoot\SystemApps\*\AppxManifest.xml" -ErrorAction SilentlyContinue |
    Where-Object { (Select-String -Path $_ -Pattern "Name=`"$([regex]::Escape($Name))`"" -Quiet) } |
    Select-Object -First 1

  if (-not $manifest) {
    Write-Warning "failed $Title - AppxManifest.xml not found in SystemApps"
    return
  }
  if (-not $PSCmdlet.ShouldProcess($Name, 'Restore')) { return }

  try {
    $deprov | ForEach-Object { Remove-Item $_.PSPath -Force }
    Add-AppxPackage -Register $manifest.FullName -DisableDevelopmentMode
    Write-Host "ok     $Title"
  }
  catch {
    Write-Warning "failed $Title - $(Hide-Profile $_.Exception.Message)"
  }
}

<#
.SYNOPSIS
  Finds the uninstall entry of a program, or $null when it is missing or
  the Publisher does not match.
#>
function Find-UninstallEntry($Program) {
  $entry = $UninstallRoots | ForEach-Object { "$_\$($Program.Key)" } |
    Where-Object { Test-Path $_ } |
    ForEach-Object { Get-ItemProperty $_ } |
    Select-Object -First 1
  if (-not $entry) { return $null }
  if ($entry.PSObject.Properties['Publisher'] -and $entry.Publisher -eq $Program.Publisher) { return $entry }
  Write-Warning "skip   $($Program.Title) - key found, but Publisher is not '$($Program.Publisher)'"
  return $null
}

<#
.SYNOPSIS
  Returns the program folder from InstallLocation or the uninstaller path.
#>
function Get-ProgramFolder($Entry) {
  if ($Entry.PSObject.Properties['InstallLocation'] -and $Entry.InstallLocation) {
    return $Entry.InstallLocation.Trim('"').TrimEnd('\')
  }
  $exe = ($Entry.UninstallString -split '"' | Where-Object { $_ -like '*.exe' } | Select-Object -First 1)
  return Split-Path $exe -Parent
}

<#
.SYNOPSIS
  Stops and deletes services and drivers whose image is in the folder.
#>
function Remove-FolderService([string] $Folder) {
  Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services' | ForEach-Object {
    $image = (Get-ItemProperty $_.PSPath -Name ImagePath -ErrorAction SilentlyContinue).ImagePath
    if (-not $image) { return }
    $path = [Environment]::ExpandEnvironmentVariables($image) -replace '^\\\?\?\\', '' -replace '"', ''
    if ($path -notlike "$Folder\*") { return }
    Write-Host "       service $($_.PSChildName)"
    & sc.exe stop $_.PSChildName | Out-Null
    & sc.exe delete $_.PSChildName | Out-Null
  }
}

<#
.SYNOPSIS
  Removes scheduled tasks and Run entries that point into the folder.
#>
function Remove-FolderAutostart([string] $Folder) {
  Get-ScheduledTask -ErrorAction SilentlyContinue |
    Where-Object { $_.Actions | Where-Object { $_.PSObject.Properties['Execute'] -and $_.Execute -and $_.Execute.Trim('"') -like "$Folder\*" } } |
    ForEach-Object {
      Write-Host "       task $($_.TaskPath)$($_.TaskName)"
      Unregister-ScheduledTask -TaskName $_.TaskName -TaskPath $_.TaskPath -Confirm:$false
    }
  $runKeys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run'
    'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
  )
  foreach ($key in $runKeys | Where-Object { Test-Path $_ }) {
    $values = (Get-ItemProperty $key).PSObject.Properties | Where-Object { $_.Name -notlike 'PS*' }
    $values | Where-Object { "$($_.Value)" -like "*$Folder\*" } | ForEach-Object {
      Write-Host "       run $($_.Name)"
      Remove-ItemProperty $key -Name $_.Name
    }
  }
}

<#
.SYNOPSIS
  Removes one desktop program with its uninstaller and leftovers.
#>
function Remove-Program([string] $Name, $Program) {
  $entry = Find-UninstallEntry $Program
  if (-not $entry) {
    Write-Host "skip   $($Program.Title) - not installed"
    return
  }
  if (-not $PSCmdlet.ShouldProcess($Program.Title, 'Uninstall')) { return }

  $folder = Get-ProgramFolder $entry
  try {
    Get-Process -Name $Program.Processes -ErrorAction SilentlyContinue | Stop-Process -Force
    Remove-FolderService $folder

    $exe = ($entry.UninstallString -split '"' | Where-Object { $_ -like '*.exe' } | Select-Object -First 1)
    if ($exe -and (Test-Path $exe)) {
      $p = Start-Process $exe -ArgumentList '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -Wait -PassThru
      if ($p.ExitCode -ne 0) { Write-Warning "  uninstaller exit code $($p.ExitCode)" }
    }

    Remove-FolderAutostart $folder
    if (Test-Path $folder) { Remove-Item $folder -Recurse -Force }
    $UninstallRoots | ForEach-Object { "$_\$($Program.Key)" } |
      Where-Object { Test-Path $_ } | ForEach-Object { Remove-Item $_ -Recurse -Force }
    Write-Host "ok     $($Program.Title)"
  }
  catch {
    Write-Warning "failed $($Program.Title) - $(Hide-Profile $_.Exception.Message)"
  }
}

# Guard: unknown names in -Only
$names = if ($Only) { $Only } else { @($Apps.Keys) + @($Programs.Keys) }
$unknown = $names | Where-Object { -not $Apps.Contains($_) -and -not $Programs.Contains($_) }
if ($unknown) {
  $known = @($Apps.Keys) + @($Programs.Keys)
  throw "Not on the list: $($unknown -join ', '). Known: $($known -join ', ')"
}

foreach ($name in $names) {
  if ($Programs.Contains($name)) {
    if ($Undo) { Write-Host "skip   $($Programs[$name].Title) - can not be restored"; continue }
    Remove-Program $name $Programs[$name]
    continue
  }
  if ($Undo) { Restore-SystemApp $name $Apps[$name]; continue }
  Remove-SystemApp $name $Apps[$name]
}
