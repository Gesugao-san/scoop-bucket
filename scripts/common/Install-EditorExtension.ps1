<#
.SYNOPSIS
  Installs a VS Code extension (.vsix) into every VS Code-based editor found, or removes it.

.DESCRIPTION
  Used by the bucket's *-Extension packages (Cline-Extension, Kilo-Code-Extension). The editors are
  found by their command-line launchers on the PATH: VS Code (code), VS Code Insiders
  (code-insiders), Cursor (cursor), VSCodium (codium) and Windsurf (windsurf). Each found editor runs
  `<cli> --install-extension <vsix> --force` or `<cli> --uninstall-extension <id>`; an editor that
  fails only gets a warning, so one broken editor does not stop the others.

.PARAMETER Action
  Install or Uninstall.

.PARAMETER Vsix
  Path of the .vsix file; needed for Install.

.PARAMETER Id
  The extension's identifier, publisher.name (for example saoudrizwan.claude-dev); needed for Uninstall.

.OUTPUTS
  [string[]] One line per editor, for the manifest to show.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('Install', 'Uninstall')] [string] $Action,
  [string] $Vsix,
  [Parameter(Mandatory)] [string] $Id
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Command-line launcher -> editor name, in the order they are tried.
$Editors = [ordered]@{
  'code'          = 'VS Code'
  'code-insiders' = 'VS Code Insiders'
  'cursor'        = 'Cursor'
  'codium'        = 'VSCodium'
  'windsurf'      = 'Windsurf'
}

<#
.SYNOPSIS
  Returns the editors whose launcher is on the PATH, as objects with Cli, Name and Path.
#>
function Find-Editor {
  foreach ($cli in $Editors.Keys) {
    $cmd = Get-Command $cli -CommandType Application, ExternalScript -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $cmd) { continue }
    [pscustomobject]@{ Cli = $cli; Name = $Editors[$cli]; Path = $cmd.Source }
  }
}

$found = @(Find-Editor)
if (-not $found) {
  "No VS Code-based editor found on the PATH (code, code-insiders, cursor, codium, windsurf)."
  return
}
if ($Action -eq 'Install' -and -not (Test-Path -LiteralPath $Vsix)) { throw "VSIX not found: $Vsix" }

$arguments = if ($Action -eq 'Install') { @('--install-extension', $Vsix, '--force') } else { @('--uninstall-extension', $Id) }
foreach ($editor in $found) {
  & $editor.Path @arguments *> $null
  $verb = if ($Action -eq 'Install') { 'installed into' } else { 'removed from' }
  if ($LASTEXITCODE -eq 0) { "$Id $verb $($editor.Name)"; continue }
  Write-Warning "$($editor.Name) ($($editor.Cli)) failed with exit code $LASTEXITCODE"
}
