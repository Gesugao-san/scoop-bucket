<#
.SYNOPSIS
  Downloads Enjoy Block from Yandex Disk and unpacks it, for the Enjoy-Block package of the gesu Scoop
  bucket.

.DESCRIPTION
  Enjoy Robotics publishes Enjoy Block only as a public Yandex Disk link, and Yandex Disk hands out the
  file itself only through a download link that expires after a few hours. So the manifest downloads
  the file's metadata from the Yandex Disk public API instead (name, size, SHA-256, upload date), and
  the manifest's hash pins that metadata and with it the SHA-256 of the archive.

  This script:
    1. reads the metadata file that Scoop downloaded into the app folder;
    2. reuses the archive from Scoop's cache when its SHA-256 matches, otherwise asks the public API
       for a fresh download link and downloads it (aria2c if installed, else curl.exe, else
       Invoke-WebRequest), into a .part file first;
    3. checks the size and the SHA-256 against the metadata and moves it into Scoop's cache;
    4. unpacks the folder that holds EnjoyBlock.exe into the app folder with Scoop's
       Expand-7zipArchive, and renames the drivers folder ("TTL - <Russian for driver>") to 'drivers'.

  Runs inside Scoop's installer script and uses Scoop's Expand-7zipArchive there. Paths in messages
  show %USERPROFILE% instead of the user's profile folder.

.PARAMETER Metadata
  The metadata file (JSON from the Yandex Disk public API) that Scoop downloaded.

.PARAMETER PublicUrl
  The public Yandex Disk link of the archive.

.PARAMETER Destination
  The app folder to unpack into.

.PARAMETER CacheFile
  Where to keep the archive between installs (in Scoop's cache).

.OUTPUTS
  Short status lines for the user.

.EXAMPLE
  .\Install-EnjoyBlock.ps1 -Metadata "$dir\enjoy-block-source.json" -PublicUrl 'https://disk.yandex.ru/d/xPntgPoDjNVviw' -Destination "$dir" -CacheFile "$cachedir\Enjoy-Block#2025.03.28#EnjoyBlock.zip"
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [string] $Metadata,

  [Parameter(Mandatory)]
  [string] $PublicUrl,

  [Parameter(Mandatory)]
  [string] $Destination,

  [Parameter(Mandatory)]
  [string] $CacheFile
)

$apiRoot = 'https://cloud-api.yandex.net/v1/disk/public/resources'

<#
.SYNOPSIS
  Replaces the user's profile folder in a message with %USERPROFILE% (see docs/conventions.md).
#>
function Hide-Profile([string] $Text) {
  if (!$env:USERPROFILE) { return $Text }
  return $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Returns the SHA-256 of a file in lower case, or $null when the file is missing.
#>
function Get-Sha256([string] $Path) {
  if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { return $null }
  return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

<#
.SYNOPSIS
  Reads the metadata file and checks that it has everything the download needs.
#>
function Read-SourceInfo {
  if (!(Test-Path -LiteralPath $Metadata -PathType Leaf)) {
    throw "The metadata file '$(Hide-Profile $Metadata)' is missing."
  }
  $info = Get-Content -LiteralPath $Metadata -Raw -Encoding UTF8 | ConvertFrom-Json
  if (!$info.sha256 -or !$info.size -or !$info.name) {
    throw "The metadata from Yandex Disk has no name, size or SHA-256; the API may have changed. Report it in the bucket."
  }
  return $info
}

<#
.SYNOPSIS
  Asks the Yandex Disk public API for a download link; it expires after a few hours.
#>
function Get-DownloadLink {
  $uri = "$apiRoot/download?public_key=$([uri]::EscapeDataString($PublicUrl))"
  try {
    $link = (Invoke-RestMethod -Uri $uri -UseBasicParsing).href
  } catch {
    throw "Yandex Disk gave no download link ($($_.Exception.Message)). The file may have been removed or " +
      "the daily download limit reached; try again later, or download it by hand from $PublicUrl."
  }
  if (!$link) { throw "Yandex Disk gave no download link. Try again later, or download it by hand from $PublicUrl." }
  return $link
}

<#
.SYNOPSIS
  Downloads a URL into a file with the best tool at hand: aria2c, curl.exe or Invoke-WebRequest.
#>
function Invoke-FileDownload([string] $Uri, [string] $OutFile) {
  $aria2 = Get-Command aria2c -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($aria2) {
    # One link, so several connections to it; --continue resumes a .part left by an earlier attempt.
    & $aria2.Source --continue=true --max-connection-per-server=8 --split=8 --min-split-size=5M `
      --file-allocation=none --console-log-level=warn --summary-interval=0 `
      "--dir=$(Split-Path -Parent $OutFile)" "--out=$(Split-Path -Leaf $OutFile)" $Uri
    if ($LASTEXITCODE -eq 0) { return }
    Write-Warning "aria2c failed (exit code $LASTEXITCODE); trying again with another downloader."
  }
  $curl = Get-Command curl.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($curl) {
    & $curl.Source --location --fail --continue-at - --progress-bar --output $OutFile $Uri
    if ($LASTEXITCODE -eq 0) { return }
    Write-Warning "curl.exe failed (exit code $LASTEXITCODE); trying again with Invoke-WebRequest."
    Remove-Item -LiteralPath $OutFile -Force -ErrorAction SilentlyContinue
  }
  # Invoke-WebRequest shows no progress bar here: it slows the download down a lot in Windows PowerShell.
  $oldProgress = $ProgressPreference
  $ProgressPreference = 'SilentlyContinue'
  try {
    Invoke-WebRequest -Uri $Uri -OutFile $OutFile -UseBasicParsing
  } finally {
    $ProgressPreference = $oldProgress
  }
}

<#
.SYNOPSIS
  Makes sure the archive is in the cache and matches the metadata; returns status lines.
#>
function Get-Archive($Info) {
  if ((Get-Sha256 $CacheFile) -eq $Info.sha256) {
    "Using the cached '$(Hide-Profile $CacheFile)'."
    return
  }
  Remove-Item -LiteralPath $CacheFile -Force -ErrorAction SilentlyContinue
  New-Item -ItemType Directory -Path (Split-Path -Parent $CacheFile) -Force | Out-Null

  $part = "$CacheFile.part"
  "Downloading $($Info.name) from Yandex Disk ($([math]::Round($Info.size / 1MB)) MB)..."
  Invoke-FileDownload -Uri (Get-DownloadLink) -OutFile $part

  $size = if (Test-Path -LiteralPath $part) { (Get-Item -LiteralPath $part).Length } else { 0 }
  if ($size -ne $Info.size) {
    # A short file can be resumed next time; a longer one is wrong and goes.
    if ($size -gt $Info.size) { Remove-Item -LiteralPath $part -Force }
    throw "The download is $size bytes, expected $($Info.size). Run the command again to resume it."
  }
  if ((Get-Sha256 $part) -ne $Info.sha256) {
    Remove-Item -LiteralPath $part -Force
    throw "The download from Yandex Disk does not match the expected SHA-256 $($Info.sha256). Run the command " +
      "again; if it fails again, the file on Yandex Disk differs from the one the bucket knows: report it in the bucket."
  }
  Move-Item -LiteralPath $part -Destination $CacheFile -Force
}

<#
.SYNOPSIS
  Unpacks the folder that holds EnjoyBlock.exe into the destination; returns status lines.
#>
function Expand-Archive7z {
  # Unpack inside the app folder (same drive, so the moves below are renames); removed in any case.
  $work = Join-Path $Destination '_unpack'
  Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
  try {
    Expand-7zipArchive -Path $CacheFile -DestinationPath $work
    # The top folder has been 'Enjoy Block2'; find it by the exe in case upstream renames it.
    $exe = Get-ChildItem -LiteralPath $work -Filter 'EnjoyBlock.exe' -File -Recurse | Select-Object -First 1
    if (!$exe) { throw "There is no EnjoyBlock.exe in the archive; Enjoy Robotics may have changed it. Report it in the bucket." }
    Get-ChildItem -LiteralPath $exe.Directory.FullName -Force | Move-Item -Destination $Destination -Force
  } finally {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
  }

  # "TTL - <Russian for driver>" holds the CH340/CH341 and CP210x USB-serial drivers; a plain name is easier to find.
  $drivers = Get-ChildItem -LiteralPath $Destination -Directory | Where-Object { $_.Name -like 'TTL*' } | Select-Object -First 1
  if ($drivers) {
    Rename-Item -LiteralPath $drivers.FullName -NewName 'drivers'
    "USB-serial driver setups (CH340/CH341, CP210x) are in '$(Hide-Profile (Join-Path $Destination 'drivers'))'; none was installed."
  }
}

$info = Read-SourceInfo
Get-Archive $info
Expand-Archive7z
