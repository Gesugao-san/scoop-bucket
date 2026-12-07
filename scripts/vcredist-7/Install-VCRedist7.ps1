<#
.SYNOPSIS
  Installs the Visual C++ 2002 (7.0) or 2003 (7.1) runtime DLLs from Microsoft's own installers.

.DESCRIPTION
  Microsoft never shipped a standalone redistributable for Visual C++ 7.x: programs carried msvcr70.dll,
  msvcr71.dll and the rest next to their exe. The DLLs still exist inside installers that Microsoft signed:
  the .NET Framework 1.0 redistributable and the .NET Framework 1.1 SDK (the C and C++ runtimes) and the
  MFC/ATL security updates KB924642 and KB2465373 (MFC and ATL).

  The manifests VCRedist-7.0 and VCRedist-7.1 download those installers and call this script, which:
    1. checks the Authenticode signature of every download: valid, and signed by Microsoft Corporation;
    2. unpacks each DLL with 7-Zip along the path given in the spec (installer > MSI or patch > cab > file);
    3. checks each DLL's SHA256 against the spec;
    4. copies it into the 32-bit system folder (SysWOW64 on 64-bit and ARM64 Windows, System32 on 32-bit
       Windows) unless the same or a newer version is already there.

  The DLLs of that time carry no signature of their own; the signed installer and the hashes stand in for it.
  Nothing is removed on uninstall: other programs may use the files.

.PARAMETER Dir
  The app's version folder ($dir in the manifest), where Scoop put the downloads.

.PARAMETER Spec
  The .psd1 next to this script that lists the downloads and the DLLs (VCRedist-7.0.psd1, VCRedist-7.1.psd1).

.OUTPUTS
  [string[]] One line per DLL: what was done. The manifest shows them.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [string] $Dir,
  [Parameter(Mandatory)] [string] $Spec
)

$ErrorActionPreference = 'Stop'
$data = Import-PowerShellDataFile -LiteralPath $Spec

# 7-Zip: Scoop's own helper when the script runs inside Scoop, otherwise 7z on the PATH.
$sevenZip = $null
if (Get-Command Get-HelperPath -ErrorAction SilentlyContinue) { $sevenZip = Get-HelperPath -Helper 7zip }
if (!$sevenZip) { $sevenZip = (Get-Command 7z.exe -ErrorAction SilentlyContinue).Source }
if (!$sevenZip) { throw '7-Zip is needed to unpack the runtime: scoop install 7zip, then try again.' }

<#
.SYNOPSIS
  Checks that a download is signed by Microsoft Corporation and the signature is valid.
#>
function Assert-MicrosoftSignature([string] $Path) {
  $sig = Get-AuthenticodeSignature -LiteralPath $Path
  $name = Split-Path $Path -Leaf
  if ($sig.Status -ne 'Valid') { throw "$name : the signature is not valid ($($sig.Status)). The download may be damaged or replaced." }
  if ($sig.SignerCertificate.Subject -notmatch '(^|, )CN=Microsoft Corporation(,|$)') {
    throw "$name : signed by '$($sig.SignerCertificate.Subject)', not by Microsoft Corporation."
  }
}

<#
.SYNOPSIS
  Finds the largest cabinet inside a file (a hotfix exe with its payload appended) and writes it out.
#>
function Export-LargestCab([string] $Path, [string] $OutFile) {
  $bytes = [IO.File]::ReadAllBytes($Path)
  $best = -1; $bestSize = 0
  # 'MSCF' followed by four zero bytes starts a cabinet header; its size is the UInt32 at offset 8.
  # [Array]::IndexOf jumps between 'M' bytes natively; a plain loop over 65 MB is far too slow in PowerShell.
  for ($i = [Array]::IndexOf($bytes, [byte]0x4D); $i -ge 0 -and $i -le $bytes.Length - 12; $i = [Array]::IndexOf($bytes, [byte]0x4D, $i + 1)) {
    if ($bytes[$i] -ne 0x4D -or $bytes[$i + 1] -ne 0x53 -or $bytes[$i + 2] -ne 0x43 -or $bytes[$i + 3] -ne 0x46) { continue }
    if ($bytes[$i + 4] -bor $bytes[$i + 5] -bor $bytes[$i + 6] -bor $bytes[$i + 7]) { continue }
    $size = [BitConverter]::ToUInt32($bytes, $i + 8)
    if ($size -gt $bestSize -and $i + $size -le $bytes.Length) { $best = $i; $bestSize = $size }
  }
  if ($best -lt 0) { throw "$(Split-Path $Path -Leaf): no cabinet found inside." }
  $out = [IO.File]::Create($OutFile)
  try { $out.Write($bytes, $best, $bestSize) } finally { $out.Dispose() }
}

<#
.SYNOPSIS
  Unpacks one step of a path: a named entry of an archive, or the payload cab of a hotfix exe.
.DESCRIPTION
  A step is an entry name, '#:<name>' for an entry of 7-Zip's split view of an exe (-t#), or '<cab>' for
  the largest cabinet appended to a file. Each step is unpacked once and reused by later DLLs.
#>
function Expand-Step([string] $Archive, [string] $Step, [string] $WorkDir) {
  $key = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash(
      [Text.Encoding]::UTF8.GetBytes("$Archive|$Step"))).Replace('-', '').Substring(0, 16)
  $out = Join-Path $WorkDir $key
  if ($Step -eq '<cab>') {
    $file = Join-Path $out 'payload.cab'
    if (!(Test-Path -LiteralPath $file)) { New-Item -ItemType Directory -Force $out | Out-Null; Export-LargestCab $Archive $file }
    return $file
  }
  $type = @()
  $name = $Step
  if ($Step.StartsWith('#:')) { $type = @('-t#'); $name = $Step.Substring(2) }
  $file = Join-Path $out $name
  if (!(Test-Path -LiteralPath $file)) {
    & $sevenZip e -y "-o$out" @type -- $Archive $name | Out-Null
    if (!(Test-Path -LiteralPath $file)) { throw "$(Split-Path $Archive -Leaf): '$name' not found inside (7-Zip exit code $LASTEXITCODE)." }
  }
  return $file
}

<#
.SYNOPSIS
  Reads a DLL's file version as [version], or $null.
#>
function Get-DllVersion([string] $Path) {
  if (!(Test-Path -LiteralPath $Path)) { return $null }
  $info = (Get-Item -LiteralPath $Path).VersionInfo
  return [version]::new($info.FileMajorPart, $info.FileMinorPart, $info.FileBuildPart, $info.FilePrivatePart)
}

foreach ($source in $data.Sources) { Assert-MicrosoftSignature (Join-Path $Dir $source) }

# 32-bit DLLs: SysWOW64 on 64-bit (and ARM64) Windows, System32 on 32-bit Windows.
$target = if ([Environment]::Is64BitOperatingSystem) { "$env:windir\SysWOW64" } else { "$env:windir\System32" }
$work = Join-Path $Dir '_unpack'
New-Item -ItemType Directory -Force $work | Out-Null

try {
  foreach ($dll in $data.Files) {
    $path = Join-Path $Dir $dll.Path[0]
    foreach ($step in $dll.Path[1..($dll.Path.Count - 1)]) { $path = Expand-Step -Archive $path -Step $step -WorkDir $work }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $dll.Sha256) { throw "$($dll.Name): hash $hash does not match the expected $($dll.Sha256)." }

    $dest = Join-Path $target $dll.Name
    $ours = Get-DllVersion $path
    $theirs = Get-DllVersion $dest
    if ($theirs -and $theirs -ge $ours) { "$($dll.Name): $theirs is already installed"; continue }
    Copy-Item -LiteralPath $path -Destination $dest -Force
    if ($theirs) { "$($dll.Name): $theirs updated to $ours" } else { "$($dll.Name): $ours installed" }
  }
} finally {
  Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
}
