#!/usr/bin/env pwsh
<#
.SYNOPSIS
  Collects what a Scoop manifest for the Sysinternals Suite needs: hashes, headers and the files in each zip.

.DESCRIPTION
  Downloads SysinternalsSuite.zip (x86/x64) and SysinternalsSuite-ARM64.zip from download.sysinternals.com
  into a new folder under %TEMP%, then reports for each zip:
    - the HTTP headers that tell versions apart (Last-Modified, ETag, Content-Length);
    - its SHA-256;
    - every file inside it, and for each .exe/.dll/.sys: the CPU it is built for (x86, x64, ARM64),
      whether it is a GUI or a console program, its file version and description, and the state
      of its Authenticode signature with the signer.

  The report is printed, saved as sysinternals-info.txt in %TEMP% and copied to the clipboard.
  The downloads and unpacked files are deleted at the end; nothing is installed or run.

  For the gesu bucket: save the report as scripts/sysinternals/sysinternals-info.txt, then run
  make_lists.py (next to this script) to rebuild the manifest's bin and shortcuts and the launchers.

  Uses aria2c for the downloads when it is on the PATH (4 connections), otherwise Invoke-WebRequest.
  Works in Windows PowerShell 5.1 and PowerShell 7.

.PARAMETER Keep
  Keep the downloaded zips and unpacked files instead of deleting them.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Get-SysinternalsInfo.ps1

.EXAMPLE
  pwsh -File .\Get-SysinternalsInfo.ps1 -Keep
#>

[CmdletBinding()]
param(
  [switch]$Keep
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue' # Invoke-WebRequest is many times slower with the progress bar in 5.1

$Zips = [ordered]@{
  'SysinternalsSuite.zip'       = 'https://download.sysinternals.com/files/SysinternalsSuite.zip'
  'SysinternalsSuite-ARM64.zip' = 'https://download.sysinternals.com/files/SysinternalsSuite-ARM64.zip'
}

# PE header values -> readable names.
$Machines = @{ 0x014C = 'x86'; 0x8664 = 'x64'; 0xAA64 = 'ARM64'; 0x01C4 = 'ARM' }
$Subsystems = @{ 1 = 'native'; 2 = 'gui'; 3 = 'console'; 10 = 'efi' }

<#
.SYNOPSIS
  Reads the target CPU and subsystem from a PE file's headers.
.OUTPUTS
  PSCustomObject with Machine and Subsystem, or $null when the file is not a PE image.
#>
function Get-PeInfo {
  param([Parameter(Mandatory)][string]$Path)

  $stream = [System.IO.File]::OpenRead($Path)
  try {
    $reader = New-Object System.IO.BinaryReader($stream)
    if ($stream.Length -lt 0x40) { return $null }
    if ($reader.ReadUInt16() -ne 0x5A4D) { return $null } # 'MZ'

    $stream.Position = 0x3C
    $peOffset = $reader.ReadInt32()
    if ($peOffset -le 0 -or $peOffset + 0x60 -gt $stream.Length) { return $null }

    $stream.Position = $peOffset
    if ($reader.ReadUInt32() -ne 0x00004550) { return $null } # 'PE\0\0'

    $machine = $reader.ReadUInt16()
    # Optional header starts 24 bytes after the signature; Subsystem is at offset 68 in both PE32 and PE32+.
    $stream.Position = $peOffset + 24 + 68
    $subsystem = $reader.ReadUInt16()

    [PSCustomObject]@{
      Machine   = if ($Machines.ContainsKey([int]$machine)) { $Machines[[int]$machine] } else { '0x{0:X4}' -f $machine }
      Subsystem = if ($Subsystems.ContainsKey([int]$subsystem)) { $Subsystems[[int]$subsystem] } else { "$subsystem" }
    }
  } finally {
    $stream.Dispose()
  }
}

<#
.SYNOPSIS
  Returns the signature state and signer of a file, or 'n/a' where Authenticode is not available.
#>
function Get-SignatureText {
  param([Parameter(Mandatory)][string]$Path)

  if (-not (Get-Command Get-AuthenticodeSignature -ErrorAction SilentlyContinue)) { return 'n/a' }
  $signature = Get-AuthenticodeSignature -LiteralPath $Path
  if (-not $signature.SignerCertificate) { return "$($signature.Status)" }
  $signer = $signature.SignerCertificate.GetNameInfo([System.Security.Cryptography.X509Certificates.X509NameType]::SimpleName, $false)
  "$($signature.Status) ($signer)"
}

<#
.SYNOPSIS
  Downloads a URL to a file, with aria2c when available.
#>
function Save-Url {
  param(
    [Parameter(Mandatory)][string]$Url,
    [Parameter(Mandatory)][string]$Destination
  )

  $aria2 = Get-Command aria2c -ErrorAction SilentlyContinue
  if (-not $aria2) {
    Invoke-WebRequest -Uri $Url -OutFile $Destination -UseBasicParsing
    return
  }
  & $aria2.Source --quiet=true --allow-overwrite=true -x4 -s4 -d (Split-Path $Destination) -o (Split-Path $Destination -Leaf) $Url
  if ($LASTEXITCODE -ne 0) { throw "aria2c failed with exit code $LASTEXITCODE for $Url" }
}

<#
.SYNOPSIS
  Returns the report lines for one zip: headers, hash and its files.
#>
function Get-ZipReport {
  param(
    [Parameter(Mandatory)][string]$Name,
    [Parameter(Mandatory)][string]$Url,
    [Parameter(Mandatory)][string]$WorkDir
  )

  $zipPath = Join-Path $WorkDir $Name
  $unpacked = Join-Path $WorkDir ([System.IO.Path]::GetFileNameWithoutExtension($Name))

  "## $Name"
  "url: $Url"
  $head = Invoke-WebRequest -Uri $Url -Method Head -UseBasicParsing
  foreach ($header in 'Last-Modified', 'ETag', 'Content-Length', 'Content-MD5') {
    $value = $head.Headers[$header]
    if ($value) { "${header}: $(@($value) -join ', ')" }
  }

  Save-Url -Url $Url -Destination $zipPath
  "sha256: $((Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash.ToLowerInvariant())"
  "size: $((Get-Item -LiteralPath $zipPath).Length)"

  Add-Type -AssemblyName System.IO.Compression.FileSystem
  [System.IO.Compression.ZipFile]::ExtractToDirectory($zipPath, $unpacked)

  ''
  'file | bytes | cpu | type | version | description | signature'
  $files = Get-ChildItem -LiteralPath $unpacked -Recurse -File | Sort-Object FullName
  foreach ($file in $files) {
    $relative = $file.FullName.Substring($unpacked.Length + 1)
    if ($file.Extension -notin '.exe', '.dll', '.sys') {
      "$relative | $($file.Length) | - | - | - | - | -"
      continue
    }
    $pe = Get-PeInfo -Path $file.FullName
    $info = $file.VersionInfo
    $cpu = if ($pe) { $pe.Machine } else { '?' }
    $type = if ($pe) { $pe.Subsystem } else { '?' }
    $description = "$($info.FileDescription)".Trim()
    "$relative | $($file.Length) | $cpu | $type | $("$($info.FileVersion)".Trim()) | $description | $(Get-SignatureText -Path $file.FullName)"
  }
  "files: $($files.Count)"
  ''
}

# --- main ---

$workDir = Join-Path ([System.IO.Path]::GetTempPath()) ("sysinternals-info-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $workDir | Out-Null
$reportPath = Join-Path ([System.IO.Path]::GetTempPath()) 'sysinternals-info.txt'

try {
  $report = @(
    "# Sysinternals Suite, checked $((Get-Date).ToUniversalTime().ToString('yyyy-MM-dd HH:mm')) UTC"
    "# PowerShell $($PSVersionTable.PSVersion), aria2c: $([bool](Get-Command aria2c -ErrorAction SilentlyContinue))"
    ''
  )
  foreach ($entry in $Zips.GetEnumerator()) {
    Write-Host "Checking $($entry.Key)..."
    $report += Get-ZipReport -Name $entry.Key -Url $entry.Value -WorkDir $workDir
  }

  $report | Set-Content -LiteralPath $reportPath -Encoding UTF8
  $report
  if (Get-Command Set-Clipboard -ErrorAction SilentlyContinue) {
    $report | Set-Clipboard
    Write-Host "`nCopied to the clipboard."
  }
  Write-Host "Saved to $($reportPath -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%')"
} finally {
  if ($Keep) {
    Write-Host "Downloads kept in $($workDir -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%')"
  } else {
    Remove-Item -LiteralPath $workDir -Recurse -Force -ErrorAction SilentlyContinue
  }
}
