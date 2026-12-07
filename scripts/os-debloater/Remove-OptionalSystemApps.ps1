<#
.SYNOPSIS
  Removes optional Windows system apps that Windows marks as non-removable.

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

  Not supported by Microsoft. A cumulative update can bring the packages
  back; run the script again then. Make a restore point first.

.PARAMETER Undo
  Restore the packages: remove the Deprovisioned keys and register the
  packages again for the current user.

.PARAMETER Only
  Package family base names to process instead of the whole list, for
  example -Only Microsoft.ECApp.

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

# Guard: unknown names in -Only
$names = if ($Only) { $Only } else { @($Apps.Keys) }
$unknown = $names | Where-Object { -not $Apps.Contains($_) }
if ($unknown) {
  throw "Not on the list: $($unknown -join ', '). Known: $($Apps.Keys -join ', ')"
}

$action = if ($Undo) { 'Restore-SystemApp' } else { 'Remove-SystemApp' }
foreach ($name in $names) {
  & $action $name $Apps[$name]
}
