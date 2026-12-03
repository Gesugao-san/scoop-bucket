<#
.SYNOPSIS
  Lists third-party firewalls found on this system, so that a firewall package can warn before a second
  one starts filtering next to it.

.DESCRIPTION
  Two firewalls that both filter through the Windows Filtering Platform (WFP) or their own drivers apply
  their rules on top of each other: a connection one of them allows can still be blocked by the other, and
  which one asks first is not defined. This helper reports the firewalls it knows, so that the firewall
  packages of this bucket (simplewall, Fort-Firewall, Portmaster, TinyWall) can warn on install. It only reports;
  it never stops anything.

  A firewall counts as found when one of these exists:
  - an entry in Settings > Apps (Uninstall keys in HKLM, its 32-bit view and HKCU);
  - its service;
  - for simplewall, which is portable: a running simplewall process or a Scoop install of it in any
    bucket (user or global), gesu/simplewall-beta included.

  Windows Defender Firewall is not reported: it is part of Windows, and these programs work next to it.

.PARAMETER Except
  Name of the calling package's own firewall, as listed in the table below ('simplewall', 'Fort Firewall',
  'TinyWall', 'Portmaster'); it is left out of the result.

.OUTPUTS
  String, one per firewall found: its name and where it was found. No output means none was found.

.EXAMPLE
  foreach ($line in & .\scripts\common\Find-OtherFirewall.ps1 -Except 'simplewall') { warn $line }
#>
[CmdletBinding()]
param(
  [string] $Except = ''
)

Set-StrictMode -Version Latest

# Name -> how to find it: DisplayName pattern in Settings > Apps, and service name.
$known = [ordered]@{
  'simplewall'    = @{ DisplayName = 'simplewall*';    Service = $null }
  'Fort Firewall' = @{ DisplayName = 'Fort Firewall*'; Service = 'FortFirewallSvc' }
  'TinyWall'      = @{ DisplayName = 'TinyWall*';      Service = 'TinyWall' }
  'Portmaster'    = @{ DisplayName = 'Portmaster*';    Service = 'PortmasterCore' }
}

$uninstallRoots = @(
  'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall',
  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall',
  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
)
$entries = @(Get-ChildItem $uninstallRoots -ErrorAction SilentlyContinue |
  Get-ItemProperty -ErrorAction SilentlyContinue |
  Where-Object { $_.PSObject.Properties['DisplayName'] -and $_.DisplayName })

<#
.SYNOPSIS
  Returns where one firewall was found, or nothing.
#>
function Find-Firewall {
  param(
    [string] $Name,
    [hashtable] $Probe
  )

  $entry = $entries | Where-Object { $_.DisplayName -like $Probe.DisplayName } | Select-Object -First 1
  if ($entry) { return "$Name is installed ($($entry.DisplayName), see Settings > Apps)." }

  if ($Probe.Service -and (Get-Service -Name $Probe.Service -ErrorAction SilentlyContinue)) {
    return "$Name is installed (service $($Probe.Service))."
  }

  if ($Name -ne 'simplewall') { return }

  # simplewall is portable: no Settings > Apps entry unless its own installer was used.
  if (Get-Process -Name 'simplewall' -ErrorAction SilentlyContinue) { return 'simplewall is running.' }

  $scoopRoots = @(
    $(if ($env:SCOOP) { $env:SCOOP } else { Join-Path $env:USERPROFILE 'scoop' }),
    $(if ($env:SCOOP_GLOBAL) { $env:SCOOP_GLOBAL } else { Join-Path $env:ProgramData 'scoop' })
  )
  # gesu/simplewall-beta counts as simplewall too.
  foreach ($root in $scoopRoots) {
    foreach ($package in 'simplewall', 'simplewall-beta') {
      $appDir = Join-Path $root "apps\$package"
      if (Test-Path -LiteralPath (Join-Path $appDir 'current')) {
        return "simplewall is installed with Scoop ($($appDir -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'))."
      }
    }
  }
}

foreach ($name in $known.Keys) {
  if ($name -eq $Except) { continue }
  Find-Firewall -Name $name -Probe $known[$name]
}
