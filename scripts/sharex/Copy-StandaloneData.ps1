<#
.SYNOPSIS
  Copies the data of a ShareX installed without Scoop (upstream's installer or Steam) into the Scoop
  package's empty persist folder.

.DESCRIPTION
  ShareX keeps everything in one personal folder: settings (ApplicationConfig.json), hotkeys
  (HotkeysConfig.json), uploaders (UploadersConfig.json), history (History.db), image effects, and by
  default the screenshots. An installed copy uses 'Documents\ShareX', unless the folder was moved with
  PersonalPath.cfg or the 'PersonalPath' policy under HKLM\ or HKCU\SOFTWARE\ShareX. The Scoop package
  runs ShareX in portable mode (the 'Portable' file in the zip), which uses the persisted 'ShareX' folder
  next to ShareX.exe instead.

  The folder is found the way ShareX itself finds it (ShareX/Infrastructure/PersonalPathManager.cs):
  the registry policy first, then PersonalPath.cfg in 'Documents\ShareX' (or in %LOCALAPPDATA%\ShareX,
  where older versions kept it), then 'Documents\ShareX'. Everything in it is copied except
  'Screenshots', 'Logs' and 'Backup', which can be large and stay where they are. The originals are never
  changed. Nothing is copied when the destination already has ApplicationConfig.json.

.PARAMETER Destination
  The persisted personal folder: $persist_dir\ShareX in a hook.

.OUTPUTS
  System.String messages for the caller to show with Scoop's 'info', with the user's profile folder
  written as %USERPROFILE%. No output means there was nothing to copy.

.EXAMPLE
  & .\scripts\sharex\Copy-StandaloneData.ps1 -Destination "$persist_dir\ShareX" | ForEach-Object { info $_ }
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [string] $Destination
)

Set-StrictMode -Version Latest

# Folders that stay in the old personal folder: screenshots can take gigabytes, logs and automatic
# backups of the settings are of no use to the new copy. PersonalPath.cfg would point the new copy away.
$skip = 'Screenshots', 'Logs', 'Backup', 'PersonalPath.cfg'

<#
.SYNOPSIS
  Replaces the user's profile folder in a path with %USERPROFILE%, for messages.
#>
function Hide-Profile([string] $path) {
  return $path -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Turns a path as ShareX stores it into a full path, or $null if it cannot be resolved.
#>
function Resolve-PersonalPath([string] $value) {
  if ([string]::IsNullOrWhiteSpace($value)) { return $null }
  $expanded = [Environment]::ExpandEnvironmentVariables($value.Trim())
  # A relative path is relative to the old copy's folder, which is unknown here.
  if (-not [IO.Path]::IsPathRooted($expanded)) { return $null }
  return $expanded
}

<#
.SYNOPSIS
  Returns the personal folders an installed ShareX may use, most specific first.
#>
function Get-Candidate {
  # GetFolderPath returns an empty string when the Documents folder is missing (a broken redirection).
  $myDocuments = [Environment]::GetFolderPath('MyDocuments')
  $documents = if ($myDocuments) { Join-Path $myDocuments 'ShareX' }

  foreach ($hive in 'HKLM:', 'HKCU:') {
    $policy = Get-ItemProperty -LiteralPath "$hive\SOFTWARE\ShareX" -Name 'PersonalPath' -ErrorAction SilentlyContinue
    if ($policy) { Resolve-PersonalPath $policy.PersonalPath }
  }

  $configs = @("$env:LOCALAPPDATA\ShareX\PersonalPath.cfg")
  if ($documents) { $configs = @(Join-Path $documents 'PersonalPath.cfg') + $configs }
  foreach ($config in $configs) {
    if (Test-Path -LiteralPath $config -PathType Leaf) {
      Resolve-PersonalPath (Get-Content -LiteralPath $config -Raw -Encoding utf8)
    }
  }

  if ($documents) { $documents }
}

if (Test-Path -LiteralPath (Join-Path $Destination 'ApplicationConfig.json')) { return }

$source = Get-Candidate |
  Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $_ 'ApplicationConfig.json') -PathType Leaf) } |
  Select-Object -First 1
if (-not $source) { return }

$fullSource = [IO.Path]::GetFullPath($source).TrimEnd('\')
$fullDestination = [IO.Path]::GetFullPath($Destination).TrimEnd('\')
if ($fullSource -eq $fullDestination) { return }

New-Item -ItemType Directory -Path $Destination -Force | Out-Null
Get-ChildItem -LiteralPath $source -Force |
  Where-Object { $skip -notcontains $_.Name } |
  ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $Destination -Recurse -Force }

"Copied ShareX's settings, hotkeys, uploaders and history from '$(Hide-Profile $source)' (the originals stay in place)."
$left = @($skip | Where-Object { $_ -ne 'PersonalPath.cfg' -and (Test-Path -LiteralPath (Join-Path $source $_)) })
if ($left) {
  "Not copied, still in that folder: $($left -join ', '). Past screenshots stay there; new ones go to the persisted folder unless 'Use custom screenshots folder' is set."
}
