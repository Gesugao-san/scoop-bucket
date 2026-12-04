<#
.SYNOPSIS
  Installs, adopts or removes the Microsoft Teams MSIX package for the Microsoft-Teams and
  Microsoft-Teams-Provisioned packages of the gesu Scoop bucket.

.DESCRIPTION
  New Microsoft Teams ships only as an MSIX package (package family MSTeams_8wekyb3d8bbwe). It cannot run
  from a plain folder: it needs the package identity that Windows gives it on registration. So Scoop keeps
  Microsoft's signed MSIX in the app folder and this script registers or removes it.

  Two scopes, one per package:
    - User:    Add-AppxPackage / Remove-AppxPackage for the current user (no admin rights, the same as
               Microsoft's MSTeamsSetup.exe does).
    - Machine: teamsbootstrapper.exe -p -o <msix> provisions Teams for every user of the machine, and
               teamsbootstrapper.exe -x removes it for every user (admin rights; Microsoft's supported way
               for bulk installs, which also sets up the Office interop the plain MSIX lacks).

  Install action, by what is already there:
    - no Teams:                 register (User) or provision (Machine) the MSIX.
    - Teams, older:             upgrade it in place; a running Teams is closed for that.
    - Teams, same or newer:     leave it as it is; Scoop tracks it from now on. Teams updates itself, so a
                                copy newer than the manifest is normal, and an MSIX cannot be downgraded.

  The script throws on any error; the manifest turns that into Scoop's usual error message.

.PARAMETER Action
  'Install' (also used for updates) or 'Uninstall'.

.PARAMETER Scope
  'User' (package Microsoft-Teams) or 'Machine' (package Microsoft-Teams-Provisioned).

.PARAMETER MsixPath
  Path to MSTeams-<arch>.msix. Install only.

.PARAMETER Version
  Version of the MSIX in MsixPath, as in the manifest. Install only.

.PARAMETER Bootstrapper
  Path to teamsbootstrapper.exe. Machine scope only.

.OUTPUTS
  A short status line for the user.

.EXAMPLE
  .\Invoke-Teams.ps1 -Action Install -Scope User -MsixPath "$dir\MSTeams-x64.msix" -Version 26304.1207.5384.858

.EXAMPLE
  .\Invoke-Teams.ps1 -Action Uninstall -Scope Machine -Bootstrapper "$dir\teamsbootstrapper.exe"
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [ValidateSet('Install', 'Uninstall')]
  [string] $Action,

  [Parameter(Mandatory)]
  [ValidateSet('User', 'Machine')]
  [string] $Scope,

  [string] $MsixPath,

  [string] $Version,

  [string] $Bootstrapper
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$PackageName = 'MSTeams'

# The MSIX declares Windows 10 1809 (build 17763) as its minimum.
$MinimumBuild = 17763

<#
.SYNOPSIS
  Loads the Appx module in both hosts Scoop runs in.

.DESCRIPTION
  In PowerShell 7 the Appx cmdlets fail with 'Operation is not supported on this platform' unless the
  module is loaded through Windows PowerShell compatibility.
#>
function Import-AppxModule {
  if (Get-Command Add-AppxPackage -ErrorAction SilentlyContinue) { return }
  if ($PSVersionTable.PSEdition -ne 'Core') {
    Import-Module Appx
    return
  }
  Import-Module Appx -UseWindowsPowerShell -WarningAction SilentlyContinue
}

<#
.SYNOPSIS
  Returns the highest version of Teams registered for the current user, or $null.
#>
function Get-UserTeamsVersion {
  $package = Get-AppxPackage -Name $PackageName | Sort-Object { [version]$_.Version } | Select-Object -Last 1
  if (!$package) { return $null }
  [version]$package.Version
}

<#
.SYNOPSIS
  Returns the highest version of Teams provisioned for all users, or $null.
#>
function Get-ProvisionedTeamsVersion {
  $package = Get-AppxProvisionedPackage -Online |
    Where-Object { $_.DisplayName -eq $PackageName } |
    Sort-Object { [version]$_.Version } |
    Select-Object -Last 1
  if (!$package) { return $null }
  [version]$package.Version
}

<#
.SYNOPSIS
  Runs teamsbootstrapper.exe and returns its parsed JSON answer; throws when it reports a failure.
#>
function Invoke-Bootstrapper {
  param(
    [Parameter(Mandatory)] [AllowEmptyString()] [string] $Path,
    [Parameter(Mandatory)] [string[]] $Arguments
  )

  if (!$Path -or !(Test-Path -LiteralPath $Path)) { throw "teamsbootstrapper.exe was not found at '$Path'." }

  $output = & $Path @Arguments 2>&1 | Out-String
  $exitCode = $LASTEXITCODE
  # The answer is a JSON object such as {"success": true}; anything else is passed on as it is.
  $result = $null
  if ($output -match '(?s)\{.*\}') {
    try { $result = $Matches[0] | ConvertFrom-Json } catch { $result = $null }
  }
  if ($result -and $result.success) { return $result }
  $message = if ($result -and $result.PSObject.Properties['errorMessage']) { $result.errorMessage } else { $output.Trim() }
  throw "teamsbootstrapper.exe $($Arguments -join ' ') failed (exit code $exitCode): $message"
}

<#
.SYNOPSIS
  Closes the current user's Teams processes, so that a package can be removed.
#>
function Close-TeamsProcess {
  Get-Process -Name 'ms-teams', 'ms-teamsupdate', 'msteams_autostarter' -ErrorAction SilentlyContinue |
    Where-Object { $_.SessionId -eq [Diagnostics.Process]::GetCurrentProcess().SessionId } |
    Stop-Process -Force -ErrorAction SilentlyContinue
}

function Install-UserPackage {
  $installed = Get-UserTeamsVersion
  if ($installed -and $installed -ge [version]$Version) {
    return "Microsoft Teams $installed is already installed for this user (it updates itself): Scoop tracks it from now on."
  }
  Add-AppxPackage -Path $MsixPath -ForceApplicationShutdown
  if ($installed) { return "Updated Microsoft Teams from $installed to $Version for this user." }
  "Installed Microsoft Teams $Version for this user."
}

function Uninstall-UserPackage {
  $packages = @(Get-AppxPackage -Name $PackageName)
  if (!$packages) { return 'Microsoft Teams is not registered for this user any more: nothing to remove.' }
  Close-TeamsProcess
  $packages | Remove-AppxPackage
  $message = 'Removed Microsoft Teams for this user.'
  if (Get-ProvisionedTeamsVersion) {
    $message += ' It is still provisioned for all users of this machine (by gesu/Microsoft-Teams-Provisioned, an administrator or teamsbootstrapper.exe), so Windows may install it for this user again.'
  }
  $message
}

function Install-MachinePackage {
  $installed = Get-ProvisionedTeamsVersion
  if ($installed -and $installed -ge [version]$Version) {
    return "Microsoft Teams $installed is already provisioned for all users (it updates itself): Scoop tracks it from now on."
  }
  Invoke-Bootstrapper -Path $Bootstrapper -Arguments '-p', '-o', $MsixPath | Out-Null
  if ($installed) { return "Updated Microsoft Teams for all users from $installed to $Version." }
  "Provisioned Microsoft Teams $Version for all users of this machine."
}

function Uninstall-MachinePackage {
  if (!(Get-ProvisionedTeamsVersion) -and !(Get-AppxPackage -AllUsers -Name $PackageName)) {
    return 'Microsoft Teams is neither provisioned nor installed for any user: nothing to remove.'
  }
  Invoke-Bootstrapper -Path $Bootstrapper -Arguments '-x' | Out-Null
  'Removed Microsoft Teams for all users of this machine.'
}

# One handler per action and scope, instead of nested if/else.
$Handlers = @{
  'Install User'      = { Install-UserPackage }
  'Uninstall User'    = { Uninstall-UserPackage }
  'Install Machine'   = { Install-MachinePackage }
  'Uninstall Machine' = { Uninstall-MachinePackage }
}

if ([Environment]::OSVersion.Version.Build -lt $MinimumBuild) {
  throw "Microsoft Teams needs Windows 10 version 1809 (build $MinimumBuild) or later."
}
if ($Action -eq 'Install' -and !($MsixPath -and (Test-Path -LiteralPath $MsixPath))) {
  throw "The Teams MSIX was not found at '$MsixPath'."
}
if ($Action -eq 'Install' -and !$Version) { throw 'Install needs -Version.' }

Import-AppxModule
& $Handlers["$Action $Scope"]
