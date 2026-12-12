<#
.SYNOPSIS
  Checks the download hashes of the bucket's manifests, or lists the manifests whose hash upstream publishes.

.DESCRIPTION
  Upstream sometimes replaces a released file under the same name and version. Excavator re-hashes a
  manifest only when its version changes, so the manifest keeps the old hash and 'scoop install'
  stops with "Hash check failed". This script finds such manifests. It splits them by where
  autoupdate takes the hash from:

    Upstream  autoupdate reads the hash from a file upstream publishes (hash.url: a .sha256 file,
              a checksums list, an index). Re-hashing costs one small request, so Excavator forces
              it on every run: these are the manifests -ListOnly returns.
    Own       autoupdate downloads the file and hashes it itself. Re-hashing costs a full download,
              and without a hash from upstream a changed file may be a replaced or tampered one, so
              nothing is updated automatically: the monthly Hashes workflow downloads every file,
              compares and opens an issue for each manifest that no longer matches.
    All       both.

  Manifests without autoupdate count as Own. Nightly manifests are skipped: Scoop does not check
  their hash.

  Each URL gets a status:
    MISMATCH  the downloaded file has another hash than the manifest
    ERROR     the download failed (the TLS workflow reports unreachable hosts)
    OK        the hashes match

  The results are written to the pipeline. On GitHub Actions they also go to the job summary as a
  table and as annotations.

.PARAMETER App
  Manifest names, wildcards allowed. Defaults to all manifests in bucket/.

.PARAMETER Source
  Which manifests to take: Upstream, Own (the default) or All.

.PARAMETER ListOnly
  Return only the names of the matching manifests, without downloading anything. Excavator uses
  '-Source Upstream -ListOnly' to pick the manifests it re-hashes on every run.

.PARAMETER TimeoutSec
  Seconds a single download may take.

.PARAMETER Retries
  How many more times to try a download that failed.

.PARAMETER RetryDelaySec
  Seconds to wait before each retry.

.PARAMETER OpenIssues
  Open a GitHub issue (through the gh CLI) for each manifest with a MISMATCH, unless one with the
  same title is already open.

.PARAMETER FailOnMismatch
  Exit with code 1 when any URL has the status MISMATCH.

.PARAMETER UpdateSums
  Instead of checking, write the SHA-256 of each file of the selected manifests to SHA256SUMS in
  the bucket root, in sha256sum's format, one line per file: '<sha256>  <app>@<version>/<file>',
  with the architecture as a folder ('<app>@<version>/64bit/<file>') for per-architecture files.
  A line whose hash changes (a new version, or a file replaced under the same one) moves to
  SHA256SUMS.previous, so each file keeps its current and its previous hash. Manifests that store
  SHA-256 give it as it is; for the others (SHA-1, SHA-512) the file is downloaded and hashed, and
  it must match the manifest's own hash first. With -App '*' (the default) lines of manifests that
  no longer exist are dropped from both files. -Source defaults to All here.

.EXAMPLE
  .\bin\Test-Hashes.ps1 -Source Upstream -ListOnly
  Lists the manifests whose autoupdate takes the hash from upstream.

.EXAMPLE
  .\bin\Test-Hashes.ps1 -App NetTime, Privoxy
  Downloads the files of these two manifests and compares their hashes.

.EXAMPLE
  .\bin\Test-Hashes.ps1 -App platform-tools -UpdateSums
  Writes the SHA-256 of platform-tools' zip to SHA256SUMS (downloading it: the manifest has SHA-1).
#>
[CmdletBinding()]
param (
  [Parameter(Position = 0)]
  [string[]] $App = '*',

  [ValidateSet('Upstream', 'Own', 'All')]
  [string] $Source = 'Own',

  [switch] $ListOnly,

  [ValidateRange(10, 3600)]
  [int] $TimeoutSec = 900,

  [ValidateRange(0, 10)]
  [int] $Retries = 2,

  [ValidateRange(0, 300)]
  [int] $RetryDelaySec = 30,

  [switch] $OpenIssues,

  [switch] $FailOnMismatch,

  [switch] $UpdateSums
)

Set-StrictMode -Version 3
$ErrorActionPreference = 'Stop'
# Windows PowerShell 5.1 downloads many times slower while it draws a progress bar.
$ProgressPreference = 'SilentlyContinue'

$bucketDir = Join-Path $PSScriptRoot '..\bucket'
$sumsFile = Join-Path $PSScriptRoot '..\SHA256SUMS'
$previousFile = Join-Path $PSScriptRoot '..\SHA256SUMS.previous'
# -UpdateSums records every manifest unless -Source says otherwise.
if ($UpdateSums -and -not $PSBoundParameters.ContainsKey('Source')) { $Source = 'All' }

# Scoop's hash prefixes and the algorithm each one means; no prefix means SHA-256.
$hashAlgorithms = @{ sha1 = 'SHA1'; sha256 = 'SHA256'; sha512 = 'SHA512'; md5 = 'MD5' }

<#
.SYNOPSIS
  Tells whether a property exists on an object parsed from JSON.
#>
function Test-Property($Object, [string] $Name) {
  return ($null -ne $Object) -and ($null -ne $Object.PSObject.Properties[$Name])
}

<#
.SYNOPSIS
  Returns the hash blocks of a manifest's autoupdate: the top one and one per architecture.
#>
function Get-AutoupdateHash($Manifest) {
  if (-not (Test-Property $Manifest 'autoupdate')) { return }
  $autoupdate = $Manifest.autoupdate
  if (Test-Property $autoupdate 'hash') { $autoupdate.hash }
  if (-not (Test-Property $autoupdate 'architecture')) { return }
  foreach ($arch in $autoupdate.architecture.PSObject.Properties) {
    if (Test-Property $arch.Value 'hash') { $arch.Value.hash }
  }
}

<#
.SYNOPSIS
  Tells whether autoupdate takes every hash of the manifest from a file upstream publishes.
.DESCRIPTION
  True when each autoupdate hash block has a 'url' and does not ask for mode 'download', which makes
  Scoop download the file and hash it itself.
#>
function Test-UpstreamHash($Manifest) {
  $blocks = @(Get-AutoupdateHash $Manifest)
  if ($blocks.Count -eq 0) { return $false }
  foreach ($block in $blocks) {
    if (-not (Test-Property $block 'url')) { return $false }
    if ((Test-Property $block 'mode') -and $block.mode -eq 'download') { return $false }
  }
  return $true
}

<#
.SYNOPSIS
  Returns the manifests named by -App that belong to -Source, sorted by name.
#>
function Get-SelectedManifest {
  $sourceTest = @{
    Upstream = { param($m) Test-UpstreamHash $m }
    Own      = { param($m) -not (Test-UpstreamHash $m) }
    All      = { $true }
  }
  $files = Get-ChildItem $bucketDir -Filter '*.json' | Where-Object {
    $name = $_.BaseName
    @($App | Where-Object { $name -like $_ }).Count -gt 0
  }
  foreach ($file in ($files | Sort-Object BaseName)) {
    $manifest = Get-Content $file.FullName -Raw -Encoding utf8 | ConvertFrom-Json
    if (-not (& $sourceTest[$Source] $manifest)) { continue }
    [pscustomobject]@{ Name = $file.BaseName; Manifest = $manifest }
  }
}

<#
.SYNOPSIS
  Returns each download URL of a manifest with the hash the manifest gives for it.
#>
function Get-HashedUrl($Manifest) {
  $nodes = @([pscustomobject]@{ Field = 'url'; Architecture = ''; Node = $Manifest })
  if (Test-Property $Manifest 'architecture') {
    foreach ($arch in $Manifest.architecture.PSObject.Properties) {
      $nodes += [pscustomobject]@{ Field = "url ($($arch.Name))"; Architecture = $arch.Name; Node = $arch.Value }
    }
  }
  foreach ($entry in $nodes) {
    if (-not (Test-Property $entry.Node 'url') -or -not (Test-Property $entry.Node 'hash')) { continue }
    $urls = @($entry.Node.url)
    $hashes = @($entry.Node.hash)
    for ($i = 0; $i -lt $urls.Count; $i++) {
      $hash = if ($i -lt $hashes.Count) { $hashes[$i] } else { $null }
      $parts = @()
      if ($entry.Architecture) { $parts += $entry.Architecture }
      if ($urls.Count -gt 1) { $parts += "file $($i + 1)/$($urls.Count)" }
      $label = if ($parts.Count) { " [$($parts -join ', ')]" } else { '' }
      [pscustomobject]@{ Field = $entry.Field; Label = $label; Url = $urls[$i]; Hash = $hash }
    }
  }
}

<#
.SYNOPSIS
  Splits a Scoop hash ("sha1:abc..." or a bare SHA-256) into algorithm and lower-case value.
#>
function ConvertFrom-ScoopHash([string] $Hash) {
  $algorithm = 'SHA256'
  $value = $Hash
  if ($Hash -match '^(?<prefix>[a-z0-9]+):(?<value>.+)$') {
    if (-not $hashAlgorithms.ContainsKey($Matches.prefix)) { throw "Unknown hash type '$($Matches.prefix)'" }
    $algorithm = $hashAlgorithms[$Matches.prefix]
    $value = $Matches.value
  }
  return [pscustomobject]@{ Algorithm = $algorithm; Value = $value.ToLowerInvariant() }
}

<#
.SYNOPSIS
  Downloads a URL to a file, with retries. Returns $null on success, the last error otherwise.
#>
function Save-Url([string] $Url, [string] $Path) {
  # Scoop's own User-Agent: some hosts serve other content (or nothing) to unknown clients.
  $userAgent = "Scoop/1.0 (+http://scoop.sh/) PowerShell/$($PSVersionTable.PSVersion.Major).$($PSVersionTable.PSVersion.Minor)"
  # Scoop's '#/name' suffix renames the download; it is not part of the address.
  $address = $Url -replace '#.*$', ''
  $lastError = $null
  for ($try = 0; $try -le $Retries; $try++) {
    if ($try -gt 0) { Start-Sleep -Seconds $RetryDelaySec }
    try {
      Invoke-WebRequest -Uri $address -OutFile $Path -UserAgent $userAgent -TimeoutSec $TimeoutSec -UseBasicParsing
      return $null
    } catch {
      $lastError = $_.Exception.Message
    }
  }
  return $lastError
}

<#
.SYNOPSIS
  Downloads one URL of a manifest and compares its hash with the manifest's.
#>
function Test-UrlHash([string] $Name, $Entry) {
  $result = [ordered]@{
    Name = $Name; Field = $Entry.Field; Url = $Entry.Url
    Status = 'OK'; Expected = $Entry.Hash; Actual = ''; Note = ''
  }
  $expected = ConvertFrom-ScoopHash $Entry.Hash
  $file = Join-Path ([IO.Path]::GetTempPath()) ("gesu-hash-" + [guid]::NewGuid().ToString('N'))
  try {
    $downloadError = Save-Url $Entry.Url $file
    if ($downloadError) {
      $result.Status = 'ERROR'
      $result.Note = "Download failed: $downloadError"
      return [pscustomobject]$result
    }
    $actual = (Get-FileHash $file -Algorithm $expected.Algorithm).Hash.ToLowerInvariant()
    $result.Actual = if ($expected.Algorithm -eq 'SHA256') { $actual } else { "$($expected.Algorithm.ToLowerInvariant()):$actual" }
    if ($actual -ne $expected.Value) {
      $result.Status = 'MISMATCH'
      $result.Note = 'The file differs from the one the manifest was made for'
    }
    return [pscustomobject]$result
  } finally {
    Remove-Item $file -Force -ErrorAction SilentlyContinue
  }
}

<#
.SYNOPSIS
  Checks every hashed URL of the selected manifests.
#>
function Invoke-HashCheck($Selected) {
  foreach ($item in $Selected) {
    if ((Test-Property $item.Manifest 'version') -and $item.Manifest.version -eq 'nightly') { continue }
    foreach ($entry in @(Get-HashedUrl $item.Manifest)) {
      if (-not $entry.Hash) { continue }
      Write-Host "$($item.Name)$($entry.Label): $($entry.Url)"
      Test-UrlHash $item.Name $entry
    }
  }
}

<#
.SYNOPSIS
  Escapes text for a GitHub Actions workflow command (annotation).
#>
function ConvertTo-AnnotationText {
  param (
    [string] $Text,
    [switch] $Property
  )

  $escaped = $Text -replace '%', '%25' -replace "`r", '%0D' -replace "`n", '%0A'
  if (-not $Property) { return $escaped }
  $escaped -replace ':', '%3A' -replace ',', '%2C'
}

<#
.SYNOPSIS
  Writes the results to the GitHub Actions job summary and as annotations.
#>
function Write-GitHubReport([object[]] $Results) {
  if (-not $env:GITHUB_ACTIONS) { return }

  $annotationLevel = @{ MISMATCH = 'error'; ERROR = 'warning' }
  foreach ($result in $Results) {
    if (-not $annotationLevel.ContainsKey($result.Status)) { continue }
    $title = ConvertTo-AnnotationText "Hash: $($result.Name)" -Property
    $message = ConvertTo-AnnotationText "$($result.Note). $($result.Url)"
    Write-Host "::$($annotationLevel[$result.Status]) title=$title::$message"
  }

  if (-not $env:GITHUB_STEP_SUMMARY) { return }

  $cell = { param($text) ([string] $text) -replace '\|', '\|' }
  $lines = @(
    '## Hash check'
    ''
    'Downloads each file of the checked manifests and compares its hash with the manifest.'
    'A MISMATCH means the file changed under the same version: check it before forcing Excavator (see docs/automation.md#checking-hashes).'
    ''
    '| Status | Manifest | Field | URL | Note |'
    '|---|---|---|---|---|'
  )
  foreach ($result in $Results) {
    $lines += '| {0} | `{1}` | {2} | {3} | {4} |' -f $result.Status, $result.Name, $result.Field,
      (& $cell $result.Url), (& $cell $result.Note)
  }
  $lines | Out-File $env:GITHUB_STEP_SUMMARY -Append -Encoding utf8
}

<#
.SYNOPSIS
  Returns the command that re-hashes a manifest, for the Excavator tier it is in.
.DESCRIPTION
  An Excavator sees only the manifests of its own tier (Watch-Tiers.ps1), so 'force' works only in
  the right one. EOL manifests have no Excavator run: they are re-hashed with checkver locally.
#>
function Get-RehashCommand([string] $Name, [string] $Repository) {
  $tier = (& (Join-Path $PSScriptRoot 'Watch-Tiers.ps1') -Show | Where-Object Name -eq $Name).Tier
  $byTier = @{
    Frequent = @{ Note = 'the Frequent tier, Excavator 4h'; Command = "gh workflow run excavator-4h.yml -R $Repository -f force=$Name" }
    Daily    = @{ Note = 'the Daily tier, Excavator 1d'; Command = "gh workflow run excavator-1d.yml -R $Repository -f force=$Name" }
    EOL      = @{ Note = 'EOL, no Excavator: locally, then commit and push'; Command = ".\bin\checkver.ps1 $Name -ForceUpdate" }
  }
  return [pscustomobject]$byTier[$tier]
}

<#
.SYNOPSIS
  Opens an issue for a manifest whose files no longer match, unless one is already open.
#>
function Open-HashIssue([string] $Name, [object[]] $Mismatches) {
  $manifest = Get-Content (Join-Path $bucketDir "$Name.json") -Raw -Encoding utf8 | ConvertFrom-Json
  $title = "${Name}@$($manifest.version): hash mismatch"
  $open = gh issue list --state open --search "`"$title`" in:title" --json title --jq '.[].title'
  if ($open -contains $title) {
    Write-Host "Issue already open: $title"
    return
  }
  $repository = if ($env:GITHUB_REPOSITORY) { $env:GITHUB_REPOSITORY } else { 'ges4/bucket' }
  $rehash = Get-RehashCommand $Name $repository
  $files = foreach ($m in $Mismatches) {
    "- $($m.Field): $($m.Url)`n  - manifest: ``$($m.Expected)```n  - download: ``$($m.Actual)``"
  }
  $body = @(
    "The monthly hash check downloaded the files of ``$Name`` $($manifest.version) and got other hashes than the manifest has:",
    '',
    ($files -join "`n"),
    '',
    'Upstream may have replaced the file under the same version (a rebuild, a re-signed binary), or the file may have been tampered with. Upstream publishes no hash for it, so check before accepting it: the release page and its date, the signature of the binaries, VirusTotal.',
    '',
    "Then re-hash it ($($rehash.Note); see [Checking hashes](https://github.com/$repository/blob/HEAD/docs/automation.md#checking-hashes)):",
    '',
    '```powershell',
    $rehash.Command,
    '```'
  ) -join "`n"
  gh issue create --title $title --body $body | Out-Host
}

#region SHA256SUMS

<#
.SYNOPSIS
  Returns the file name of a download URL: the last path segment, or Scoop's '#/name' when the path has none.
.DESCRIPTION
  Scoop's '#/name' (such as '#/dl.7z') only tells Scoop how to unpack the file, so the real name wins.
#>
function Get-UrlFileName([string] $Url) {
  $name = [uri]::UnescapeDataString((([uri] ($Url -replace '#.*$', '')).AbsolutePath -split '/')[-1])
  if ($name) { return $name }
  if ($Url -match '#/(?<name>[^/]+)$') { return $Matches.name }
  return 'download'
}

<#
.SYNOPSIS
  Returns the SHA256SUMS entries of one manifest: Key (app, architecture, position), Name and Hash.
  Hash is $null when it could not be had (a failed download): the caller keeps the old line then.
#>
function Get-SumEntry([string] $Name, $Manifest) {
  $position = @{}
  foreach ($entry in @(Get-HashedUrl $Manifest)) {
    if (-not $entry.Hash) { continue }
    $arch = if ($entry.Field -match '\((?<arch>[^)]+)\)') { $Matches.arch } else { '' }
    $position[$arch] = 1 + [int] $position[$arch]
    $folder = if ($arch) { "$Name@$($Manifest.version)/$arch" } else { "$Name@$($Manifest.version)" }
    [pscustomobject]@{
      Key  = "$Name|$arch|$($position[$arch])"
      Name = "$folder/$(Get-UrlFileName $entry.Url)"
      Hash = Get-Sha256 $Name $entry
    }
  }
}

<#
.SYNOPSIS
  Returns the SHA-256 of one manifest URL: the manifest's own if it is SHA-256, else from a download.
.DESCRIPTION
  A download is hashed only if it matches the manifest's own hash: a file that changed is the
  monthly check's business, and its hash must not reach SHA256SUMS unchecked.
#>
function Get-Sha256([string] $Name, $Entry) {
  $expected = ConvertFrom-ScoopHash $Entry.Hash
  if ($expected.Algorithm -eq 'SHA256') { return $expected.Value }

  Write-Host "$Name$($Entry.Label): downloading $($Entry.Url) (the manifest has $($expected.Algorithm))"
  $file = Join-Path ([IO.Path]::GetTempPath()) ('gesu-sum-' + [guid]::NewGuid().ToString('N'))
  try {
    $downloadError = Save-Url $Entry.Url $file
    if ($downloadError) {
      Write-Warning "${Name}: download failed, line kept as it was: $downloadError"
      return $null
    }
    $actual = (Get-FileHash $file -Algorithm $expected.Algorithm).Hash.ToLowerInvariant()
    if ($actual -ne $expected.Value) {
      Write-Warning "${Name}: the download does not match the manifest's $($expected.Algorithm), line kept as it was"
      return $null
    }
    return (Get-FileHash $file -Algorithm SHA256).Hash.ToLowerInvariant()
  } finally {
    Remove-Item $file -Force -ErrorAction SilentlyContinue
  }
}

<#
.SYNOPSIS
  Reads a SHA256SUMS file into an ordered map: Key -> line object (Key, Name, Hash).
.DESCRIPTION
  The key is not stored in the file: it is rebuilt from each name (app, architecture folder) and
  the line's position among the lines of the same app and architecture.
#>
function Read-SumFile([string] $Path) {
  $map = [ordered]@{}
  if (-not (Test-Path $Path)) { return $map }
  $position = @{}
  foreach ($line in Get-Content $Path -Encoding utf8) {
    if ($line -notmatch '^(?<hash>[0-9a-f]{64})  (?<name>(?<app>[^@/]+)@[^/]+/(?<rest>.+))$') { continue }
    $parts = $Matches.rest -split '/'
    $arch = if ($parts.Count -gt 1) { $parts[0] } else { '' }
    $group = "$($Matches.app)|$arch"
    $position[$group] = 1 + [int] $position[$group]
    $key = "$group|$($position[$group])"
    $map[$key] = [pscustomobject]@{ Key = $key; Name = $Matches.name; Hash = $Matches.hash }
  }
  return $map
}

<#
.SYNOPSIS
  Writes a map of line objects as a SHA256SUMS file, sorted by key, with LF line endings.
#>
function Write-SumFile([string] $Path, $Map) {
  $lines = $Map.Values | Sort-Object Key | ForEach-Object { "$($_.Hash)  $($_.Name)" }
  $text = if ($lines) { ($lines -join "`n") + "`n" } else { '' }
  [IO.File]::WriteAllText($Path, $text, [Text.UTF8Encoding]::new($false))
}

<#
.SYNOPSIS
  Updates SHA256SUMS and SHA256SUMS.previous for the selected manifests.
#>
function Invoke-SumUpdate($Selected) {
  $current = Read-SumFile $sumsFile
  $previous = Read-SumFile $previousFile
  $appOf = { param($key) ($key -split '\|')[0] }

  # Apps that no longer exist leave both files, but only on a full run: a partial one sees only some apps.
  if ($App -contains '*') {
    $existing = @(Get-ChildItem $bucketDir -Filter '*.json').BaseName
    foreach ($map in $current, $previous) {
      foreach ($key in @($map.Keys)) { if ((& $appOf $key) -notin $existing) { $map.Remove($key) } }
    }
  }

  foreach ($item in $Selected) {
    $fresh = @(Get-SumEntry $item.Name $item.Manifest)
    # A file the manifest no longer has (an architecture dropped) keeps only its previous hash.
    foreach ($key in @($current.Keys | Where-Object { (& $appOf $_) -eq $item.Name -and $_ -notin $fresh.Key })) {
      $previous[$key] = $current[$key]
      $current.Remove($key)
    }
    # An entry without a hash (a failed download) keeps its old line rather than lose it.
    foreach ($entry in ($fresh | Where-Object Hash)) {
      $old = $current[$entry.Key]
      if ($old -and $old.Hash -ne $entry.Hash) { $previous[$entry.Key] = $old }
      $current[$entry.Key] = $entry
    }
  }

  Write-SumFile $sumsFile $current
  Write-SumFile $previousFile $previous
}

#endregion

$selected = @(Get-SelectedManifest)
if ($UpdateSums) {
  Invoke-SumUpdate $selected
  return
}
if ($ListOnly) {
  # Not '$selected.Name': under Set-StrictMode that throws when nothing is selected (a tier without such
  # manifests), which failed the Daily Excavator run on 2026-12-01.
  return @($selected | ForEach-Object { $_.Name })
}
if ($selected.Count -eq 0) {
  Write-Warning "No manifests found for: $($App -join ', ') ($Source)"
  return
}

$results = @(Invoke-HashCheck $selected)
Write-GitHubReport $results
$results

$mismatches = @($results | Where-Object Status -eq 'MISMATCH')
if ($OpenIssues) {
  foreach ($group in ($mismatches | Group-Object Name)) { Open-HashIssue $group.Name $group.Group }
}
if ($FailOnMismatch -and $mismatches.Count -gt 0) { exit 1 }
