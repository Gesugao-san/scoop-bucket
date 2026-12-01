<#
.SYNOPSIS
  Brings a local copy of this bucket back in line with GitHub after the bucket's history was rewritten.

.DESCRIPTION
  This bucket's history is sometimes rewritten and force-pushed (most recently on 28 November 2026; every
  rewrite is listed in CHANGELOG.md). A copy cloned before that cannot fast-forward: 'scoop update' fails to
  pull it (divergent branches, Not possible to fast-forward) or merges the old history back into it.

  For every copy of this bucket it finds, the script:
  1. fetches origin;
  2. leaves the copy alone if it already matches origin/main, and only fast-forwards it if it is just behind;
  3. otherwise (the rewrite case): aborts an unfinished merge or rebase that 'scoop update' may have left,
     saves the current state as a branch 'backup/<date>-<time>' (so nothing is lost), switches to 'main'
     (copies from before the master-to-main rename are on 'master') and resets it to origin/main.

  It stops on a copy with uncommitted changes unless -Force is given; those changes are then saved in a
  stash first ('git stash list' shows it).

  Scoop is optional. The script needs git only. Without -Path it looks for copies in Scoop's buckets folder
  ($env:SCOOP, or %USERPROFILE%\scoop; if the scoop command exists, also where that Scoop is installed) and
  recognises them by their origin URL, whatever name the bucket was added under. With -Path it repairs the
  given clone, Scoop or not.

  Runs in Windows PowerShell 5.1 and PowerShell 7. -WhatIf shows what would be done; it still fetches origin,
  which only updates the copy's view of GitHub, not its files or branches.

.PARAMETER Path
  Folder of a clone of this bucket. Default: every copy found in Scoop's buckets folder.

.PARAMETER Force
  Repair a copy with uncommitted changes too, after stashing them.

.EXAMPLE
  # The copy in the bucket may be the broken one, so download the script first:
  $script = Join-Path $env:TEMP 'Repair-BucketHistory.ps1'
  Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/Gesugao-san/scoop-bucket/main/bin/Repair-BucketHistory.ps1' -OutFile $script
  powershell -NoProfile -ExecutionPolicy Bypass -File $script -WhatIf
  powershell -NoProfile -ExecutionPolicy Bypass -File $script

.EXAMPLE
  .\bin\Repair-BucketHistory.ps1 -Path D:\src\scoop-bucket
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
  [string] $Path,
  [switch] $Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$branch = 'main'
# Matches https://, ssh and git@ URLs of the repository, with or without .git.
$originPattern = 'github\.com[:/]Gesugao-san/scoop-bucket(\.git)?/?$'
$profileDir = if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }

<#
.SYNOPSIS
  Replaces the profile folder in a path with %USERPROFILE%, so that output does not show the user name.
#>
function Hide-Profile([string] $Text) {
  if (!$profileDir) { return $Text }
  return $Text -replace [regex]::Escape($profileDir), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Runs git in a folder; returns its output lines, or throws with git's own message when it fails.
#>
function Invoke-Git([string] $Dir) {
  # A simple function, not an advanced one: git options such as --prune or -B stay in $args
  # instead of being taken for PowerShell parameters.
  $output = & git -C $Dir @args 2>&1
  if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed: $($output -join ' ')" }
  return @($output | ForEach-Object { "$_" })
}

<#
.SYNOPSIS
  Tells whether git succeeds, without output or errors (for yes/no questions such as merge-base --is-ancestor).
#>
function Test-Git([string] $Dir) {
  & git -C $Dir @args 2>&1 | Out-Null
  return ($LASTEXITCODE -eq 0)
}

<#
.SYNOPSIS
  Returns the Scoop buckets folders to search: $env:SCOOP, the default one, and the running Scoop's.
#>
function Get-BucketRoot {
  $roots = New-Object System.Collections.Generic.List[string]
  if ($env:SCOOP) { $roots.Add((Join-Path $env:SCOOP 'buckets')) }
  if ($profileDir) { $roots.Add((Join-Path $profileDir 'scoop\buckets')) }

  # scoop prefix scoop -> <root>\apps\scoop\current; the buckets are in <root>\buckets.
  $scoop = Get-Command scoop -ErrorAction SilentlyContinue
  if ($scoop) {
    try {
      $prefix = (& scoop prefix scoop 2>$null | Select-Object -First 1)
      if ($prefix) { $roots.Add((Join-Path (Split-Path (Split-Path (Split-Path "$prefix"))) 'buckets')) }
    } catch {
      Write-Verbose "scoop prefix failed: $($_.Exception.Message)"
    }
  }

  return @($roots | Where-Object { Test-Path -LiteralPath $_ } | ForEach-Object { (Resolve-Path -LiteralPath $_).Path } | Select-Object -Unique)
}

<#
.SYNOPSIS
  Returns the clones of this bucket among the given folders, recognised by their origin URL.
#>
function Find-BucketCopy([string[]] $Folders) {
  foreach ($folder in $Folders) {
    if (!(Test-Path -LiteralPath (Join-Path $folder '.git'))) { continue }
    $origin = & git -C $folder config --get remote.origin.url 2>$null
    if ($origin -match $originPattern) { $folder }
  }
}

<#
.SYNOPSIS
  Brings one clone in line with origin/main; returns a short result for the summary.
#>
function Repair-Copy([string] $Dir) {
  # $PSCmdlet below is the script's (it has SupportsShouldProcess), so -WhatIf reaches this function.
  $shown = Hide-Profile $Dir
  Write-Host "== $shown"

  Invoke-Git $Dir fetch --prune origin | Out-Null
  if (!(Test-Git $Dir rev-parse --verify --quiet "refs/remotes/origin/$branch")) {
    return "$shown`: origin has no '$branch' branch; nothing changed."
  }

  $head = @(Invoke-Git $Dir rev-parse HEAD)[0]
  $target = @(Invoke-Git $Dir rev-parse "origin/$branch")[0]
  $current = @(Invoke-Git $Dir rev-parse --abbrev-ref HEAD)[0]
  $gitDir = @(Invoke-Git $Dir rev-parse --absolute-git-dir)[0]
  $unfinished = @(@('MERGE_HEAD', 'rebase-merge', 'rebase-apply') | Where-Object { Test-Path -LiteralPath (Join-Path $gitDir $_) })

  # Already in line: nothing to do.
  if ($head -eq $target -and $current -eq $branch -and $unfinished.Count -eq 0) {
    return "$shown`: already matches origin/$branch."
  }

  # Only behind: an ordinary fast-forward, no rewrite involved.
  $dirty = @(Invoke-Git $Dir status --porcelain)
  if ($current -eq $branch -and $unfinished.Count -eq 0 -and $dirty.Count -eq 0 -and (Test-Git $Dir merge-base --is-ancestor HEAD "origin/$branch")) {
    if (!$PSCmdlet.ShouldProcess($shown, "fast-forward to origin/$branch")) {
      return "$shown`: would be fast-forwarded to origin/$branch (it is only behind)."
    }
    Invoke-Git $Dir merge --ff-only "origin/$branch" | Out-Null
    return "$shown`: fast-forwarded to origin/$branch (it was only behind)."
  }

  # Diverged: the rewrite case.
  $localOnly = @(Invoke-Git $Dir rev-list "origin/$branch..HEAD").Count
  Write-Host "  Diverged from origin/$branch ($localOnly local commit(s) not on GitHub, branch '$current')."

  if ($dirty.Count -gt 0 -and $unfinished.Count -eq 0 -and !$Force) {
    Write-Warning "$shown has uncommitted changes ($($dirty.Count) file(s)). Commit or remove them, or run again with -Force to stash them first."
    return "$shown`: skipped, uncommitted changes."
  }

  $backup = 'backup/' + (Get-Date -Format 'yyyyMMdd-HHmmss')
  if (!$PSCmdlet.ShouldProcess($shown, "save HEAD as '$backup' and reset '$branch' to origin/$branch")) {
    return "$shown`: would be reset to origin/$branch (old state saved as $backup)."
  }

  # An unfinished merge or rebase from a failed 'scoop update' blocks the reset's branch switch.
  if ($unfinished -contains 'MERGE_HEAD') { Invoke-Git $Dir merge --abort | Out-Null }
  if ($unfinished -contains 'rebase-merge' -or $unfinished -contains 'rebase-apply') { Invoke-Git $Dir rebase --abort | Out-Null }
  $dirty = @(Invoke-Git $Dir status --porcelain)
  if ($dirty.Count -gt 0) {
    if (!$Force) {
      Write-Warning "$shown still has uncommitted changes after aborting the unfinished merge or rebase. Run again with -Force to stash them first."
      return "$shown`: skipped, uncommitted changes."
    }
    Invoke-Git $Dir stash push --include-untracked -m "Repair-BucketHistory $backup" | Out-Null
    Write-Host "  Uncommitted changes stashed ('git stash list')."
  }

  $head = @(Invoke-Git $Dir rev-parse HEAD)[0]
  Invoke-Git $Dir branch $backup $head | Out-Null
  # checkout -B creates or moves 'main' to origin/main, also from 'master' or a detached HEAD.
  Invoke-Git $Dir checkout --quiet -B $branch "origin/$branch" | Out-Null
  Invoke-Git $Dir branch --quiet --set-upstream-to="origin/$branch" $branch | Out-Null
  return "$shown`: reset to origin/$branch; the old state is kept as branch '$backup'."
}

# --- Start --------------------------------------------------------------------------------------

if (!(Get-Command git -ErrorAction SilentlyContinue)) {
  throw 'git was not found. Install it (scoop install git, or from git-scm.com) and run this again.'
}

if ($Path) {
  $resolved = (Resolve-Path -LiteralPath $Path).Path
  $copies = @(Find-BucketCopy @($resolved))
  if ($copies.Count -eq 0) { throw "$(Hide-Profile $resolved) is not a git clone of Gesugao-san/scoop-bucket (checked by its origin URL)." }
} else {
  $roots = @(Get-BucketRoot)
  if ($roots.Count -eq 0) { throw 'No Scoop buckets folder was found. Give the clone with -Path.' }
  $folders = @($roots | ForEach-Object { Get-ChildItem -LiteralPath $_ -Directory | ForEach-Object { $_.FullName } })
  $copies = @(Find-BucketCopy $folders)
  if ($copies.Count -eq 0) {
    Write-Host "No copy of Gesugao-san/scoop-bucket in: $((($roots | ForEach-Object { Hide-Profile $_ }) -join ', '))."
    return
  }
}

$results = foreach ($copy in $copies) {
  try {
    Repair-Copy $copy
  } catch {
    "$(Hide-Profile $copy): failed: $(Hide-Profile $_.Exception.Message)"
  }
}

Write-Host ''
$results | ForEach-Object { Write-Host $_ }
if (Get-Command scoop -ErrorAction SilentlyContinue) {
  Write-Host ''
  Write-Host "Done. 'scoop update' should now pull the bucket again."
}

