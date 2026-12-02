<#
.SYNOPSIS
  Finds other copies of a package's commands: Scoop shims owned by another app, and executables of the
  same name on the PATH that Scoop did not install.

.DESCRIPTION
  Portable command-line packages (Deno, FFmpeg-yt-dlp, yt-dlp, yt-dlp-nightly) put commands on the PATH
  through Scoop's shims. Two things can answer the same command:

  - Another Scoop app with a shim of the same name (main/ffmpeg next to gesu/FFmpeg-yt-dlp, or
    gesu/yt-dlp next to gesu/yt-dlp-nightly). Scoop overwrites the shim with the app installed last, and
    uninstalling either app deletes it, which breaks the command for the other one. The caller stops.
  - A copy installed without Scoop (pip, winget, deno.land's install script, an unpacked zip) that is on
    the PATH. It registers nothing, so both work, and whichever comes first on the PATH answers. The
    caller only warns.

  The owner of a shim is read from its .shim file ('path = "...\apps\<app>\current\..."'). Shims of the
  calling app itself are not reported, so 'scoop update' and 'scoop install' over an old copy pass.

.PARAMETER App
  Name of the calling app, as Scoop's $app.

.PARAMETER Command
  Command names without extension, such as 'yt-dlp' or 'ffmpeg', 'ffprobe', 'ffplay'.

.PARAMETER ShimDir
  Scoop's shim folders to look in: "$scoopdir\shims" and "$globaldir\shims" in a hook.

.OUTPUTS
  PSCustomObject with Kind ('Scoop' or 'Outside'), Command, and Owner (the other app) or Path (the
  executable outside Scoop). No output means nothing was found.

.EXAMPLE
  & .\scripts\common\Find-CommandConflict.ps1 -App 'yt-dlp' -Command 'yt-dlp' -ShimDir "$scoopdir\shims", "$globaldir\shims"
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [string] $App,
  [Parameter(Mandatory)] [string[]] $Command,
  [Parameter(Mandatory)] [string[]] $ShimDir
)

Set-StrictMode -Version Latest

# Shim folders that exist, without a trailing backslash, for comparing paths.
$shimDirs = @($ShimDir | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | ForEach-Object { $_.TrimEnd('\') })

<#
.SYNOPSIS
  Returns the app that owns a Scoop shim, or $null if the shim is missing or has no app path.
#>
function Get-ShimOwner([string] $shimFile) {
  if (-not (Test-Path -LiteralPath $shimFile)) { return $null }
  $text = Get-Content -LiteralPath $shimFile -Raw -ErrorAction SilentlyContinue
  if ($text -match '(?im)^\s*path\s*=\s*"?(?<path>[^"\r\n]+)') {
    if ($Matches.path -match '\\apps\\(?<app>[^\\]+)\\') { return $Matches.app }
  }
  return $null
}

foreach ($name in $Command) {
  # Another Scoop app owns a shim of this name.
  foreach ($dir in $shimDirs) {
    $owner = Get-ShimOwner (Join-Path $dir "$name.shim")
    if ($owner -and $owner -ne $App) {
      [PSCustomObject]@{ Kind = 'Scoop'; Command = $name; Owner = $owner; Path = $null }
    }
  }

  # An executable of this name on the PATH that is not one of Scoop's shims.
  $outside = Get-Command $name -All -CommandType Application -ErrorAction SilentlyContinue |
    ForEach-Object Source |
    Where-Object { $_ -and ((Split-Path $_ -Parent).TrimEnd('\') -notin $shimDirs) } |
    Select-Object -Unique
  foreach ($path in $outside) {
    [PSCustomObject]@{ Kind = 'Outside'; Command = $name; Owner = $null; Path = $path }
  }
}
