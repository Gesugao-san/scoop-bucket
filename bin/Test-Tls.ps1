<#
.SYNOPSIS
  Checks the TLS connection to every host that the bucket's manifests and mirrors.psd1 use.

.DESCRIPTION
  Collects the URLs of each manifest (homepage, url, architecture URLs, checkver and autoupdate)
  and of its mirrors in mirrors.psd1, groups them by host, and for each host opens a TCP connection
  and a TLS handshake through the system's TLS stack (Schannel on Windows, as Scoop itself uses).
  No HTTP request is sent.

  Each host gets a status:
    FAIL  no connection, no handshake, an expired certificate or one Windows does not trust
    WARN  plain HTTP, TLS older than 1.2, a certificate that expires within -WarnDays days, or
          any FAIL of a host that manifests use only as their homepage (Scoop never downloads
          from it, so installs and updates still work)
    OK    everything else

  The results are written to the pipeline. On GitHub Actions they also go to the job summary as a
  table and as annotations, so failures show up on the run page.

  Where the check runs matters: a GitHub runner is outside Russia, so a host that fails there is
  broken on its own side, while a host that only fails on a home PC is blocked or filtered on the
  way there.

.PARAMETER App
  Manifest names to check, wildcards allowed. Defaults to all manifests in bucket/.

.PARAMETER TimeoutSec
  Seconds to wait for the TCP connection and, separately, for the TLS handshake.

.PARAMETER WarnDays
  Warn when a certificate expires within this many days.

.PARAMETER Retries
  How many more times to probe a host that gave no connection or no handshake, before it fails.
  A single dropped connection from a CI runner is common and says nothing about the host, so the
  TLS workflow passes 2; the default 0 keeps a run on your own PC fast.

.PARAMETER RetryDelaySec
  Seconds to wait before each retry.

.PARAMETER FailOnError
  Exit with code 1 when any host has the status FAIL or MITM.

.PARAMETER Baseline
  Path of the results of another run, saved as JSON (the TLS workflow uploads them as the artifact
  'tls-results'). Each host is compared with its row there:
    MITM  both runs got a certificate, but its chain ends in another root: something between this
          PC and the host shows its own certificate, such as an antivirus that scans HTTPS, a
          corporate proxy or an installed root CA used for interception. A CDN that serves other
          certificates in other regions gives the same picture, so look before you panic.
  A host that fails only here, not in the baseline, gets the note "fails only here": it is
  blocked or filtered on the way, not broken on its own side. Only the root is compared: the
  intermediate certificate changes often (Let's Encrypt picks one of several at random).

.PARAMETER CompareWithCI
  Download the latest 'tls-results' artifact of the bucket with the gh CLI and use it as -Baseline.
  The runner is outside Russia and has no interception, so this tells whether your connection is.

.EXAMPLE
  .\bin\Test-Tls.ps1
  Checks every host and prints a table.

.EXAMPLE
  .\bin\Test-Tls.ps1 -CompareWithCI | Where-Object Status -ne 'OK'
  Compares the roots this PC sees with the latest run on GitHub and shows only the problems.

.EXAMPLE
  .\bin\Test-Tls.ps1 -App TrueConf, Radmin-VPN | Format-List
  Checks only the hosts of these two apps and shows all the details.

.NOTES
  Revocation is not checked: CRL and OCSP servers are often unreachable from CI and would make
  the results flaky.
#>
[CmdletBinding()]
param (
  [Parameter(Position = 0)]
  [string[]] $App = '*',

  [ValidateRange(1, 300)]
  [int] $TimeoutSec = 15,

  [ValidateRange(0, 3650)]
  [int] $WarnDays = 21,

  [ValidateRange(0, 10)]
  [int] $Retries = 0,

  [ValidateRange(0, 300)]
  [int] $RetryDelaySec = 60,

  [switch] $FailOnError,

  [string] $Baseline,

  [switch] $CompareWithCI
)

Set-StrictMode -Version 3
$ErrorActionPreference = 'Stop'

$bucketDir = Join-Path $PSScriptRoot '..\bucket'
$mirrorsFile = Join-Path $PSScriptRoot '..\mirrors.psd1'

# The probe is C# because the certificate validation callback may run on a thread without a
# PowerShell runspace, where a script block callback would crash the process.
# C# 5 syntax only: Windows PowerShell 5.1 compiles it with the .NET Framework compiler.
if (-not ('GesuTlsProbe' -as [type])) {
  # -IgnoreWarnings: Add-Type treats compiler warnings as errors, and newer .NET versions may mark APIs obsolete.
  Add-Type -IgnoreWarnings -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Net.Security;
using System.Net.Sockets;
using System.Security.Authentication;
using System.Security.Cryptography.X509Certificates;

/// <summary>Result of one TLS probe.</summary>
public class GesuTlsProbeResult {
  public bool Handshake;
  public string Protocol = "";
  public string Subject = "";
  public string Issuer = "";
  public string Root = "";
  public DateTime NotAfter = DateTime.MinValue;
  public string PolicyErrors = "";
  public string ChainStatus = "";
  public string Error = "";
}

/// <summary>Opens a TCP connection and a TLS handshake and reports what happened.</summary>
public static class GesuTlsProbe {
  /// <summary>Probes host:port; never throws, errors go to Result.Error.</summary>
  public static GesuTlsProbeResult Probe(string host, int port, int timeoutMs) {
    var result = new GesuTlsProbeResult();
    using (var tcp = new TcpClient()) {
      try {
        if (!tcp.ConnectAsync(host, port).Wait(timeoutMs)) {
          result.Error = "TCP: no connection within " + timeoutMs / 1000 + " s";
          return result;
        }
      } catch (Exception e) {
        result.Error = "TCP: " + Innermost(e);
        return result;
      }

      // Accept every certificate so that an untrusted one is still read and reported.
      RemoteCertificateValidationCallback accept = (sender, certificate, chain, errors) => {
        result.PolicyErrors = errors.ToString();
        result.ChainStatus = DescribeChain(chain);
        result.Root = RootName(chain);
        return true;
      };

      using (var ssl = new SslStream(tcp.GetStream(), false, accept)) {
        ssl.ReadTimeout = timeoutMs;
        ssl.WriteTimeout = timeoutMs;
        try {
          // SslProtocols.None lets the OS pick the protocols, as Scoop's downloads do.
          if (!ssl.AuthenticateAsClientAsync(host, null, SslProtocols.None, false).Wait(timeoutMs)) {
            result.Error = "TLS: no handshake within " + timeoutMs / 1000 + " s";
            return result;
          }
        } catch (Exception e) {
          result.Error = "TLS: " + Innermost(e);
          return result;
        }

        result.Handshake = true;
        result.Protocol = ssl.SslProtocol.ToString();
        if (ssl.RemoteCertificate == null) return result;

        var certificate = ssl.RemoteCertificate as X509Certificate2 ?? new X509Certificate2(ssl.RemoteCertificate);
        result.Subject = certificate.GetNameInfo(X509NameType.SimpleName, false);
        result.Issuer = certificate.GetNameInfo(X509NameType.SimpleName, true);
        result.NotAfter = certificate.NotAfter.ToUniversalTime();
      }
    }
    return result;
  }

  /// <summary>Returns the name of the chain's root (its last element), or "" without a chain.</summary>
  static string RootName(X509Chain chain) {
    if (chain == null || chain.ChainElements.Count == 0) return "";
    return chain.ChainElements[chain.ChainElements.Count - 1].Certificate.GetNameInfo(X509NameType.SimpleName, false);
  }

  /// <summary>Lists the chain's problems, or returns "" when there are none.</summary>
  static string DescribeChain(X509Chain chain) {
    if (chain == null) return "";
    var problems = new List<string>();
    foreach (var status in chain.ChainStatus) problems.Add(status.Status.ToString());
    return string.Join(", ", problems);
  }

  /// <summary>Returns the innermost exception's type and message.</summary>
  static string Innermost(Exception e) {
    while (e.InnerException != null) e = e.InnerException;
    return e.GetType().Name + ": " + e.Message;
  }
}
'@
}

<#
.SYNOPSIS
  Returns the URLs of one manifest as objects with Field and Url.
#>
function Get-ManifestUrl {
  param (
    [Parameter(Mandatory = $true)] $Manifest
  )

  if ($Manifest.PSObject.Properties['homepage']) {
    [pscustomobject]@{ Field = 'homepage'; Url = $Manifest.homepage }
  }
  Get-DownloadUrl $Manifest 'url'
  Get-CheckverUrl $Manifest
  if ($Manifest.PSObject.Properties['autoupdate']) {
    Get-DownloadUrl $Manifest.autoupdate 'autoupdate'
  }
}

<#
.SYNOPSIS
  Returns the 'url' of a manifest (or of its autoupdate block) and of each architecture.
#>
function Get-DownloadUrl {
  param (
    [Parameter(Mandatory = $true)] $Node,
    [Parameter(Mandatory = $true)] [string] $Field
  )

  if ($Node.PSObject.Properties['url']) {
    foreach ($url in @($Node.url)) { [pscustomobject]@{ Field = $Field; Url = $url } }
  }
  if (-not $Node.PSObject.Properties['architecture']) { return }

  foreach ($arch in $Node.architecture.PSObject.Properties) {
    if (-not $arch.Value.PSObject.Properties['url']) { continue }
    foreach ($url in @($arch.Value.url)) {
      [pscustomobject]@{ Field = "$Field ($($arch.Name))"; Url = $url }
    }
  }
}

# Scoop's checkver shorthands and the host each one queries (see Scoop's bin/checkver.ps1).
$checkverHosts = [ordered]@{
  github      = 'https://api.github.com/'
  sourceforge = 'https://sourceforge.net/'
}

<#
.SYNOPSIS
  Returns the URL that checkver queries.
.DESCRIPTION
  When checkver reads the homepage itself (a regex without a url or a shorthand), the homepage is
  returned again with the field 'checkver': the host is then known to matter for updates, and a
  failure there is not taken for a homepage-only one (see Test-HomepageOnly).
#>
function Get-CheckverUrl {
  param (
    [Parameter(Mandatory = $true)] $Manifest
  )

  if (-not $Manifest.PSObject.Properties['checkver']) { return }
  $checkver = $Manifest.checkver
  $homepage = if ($Manifest.PSObject.Properties['homepage']) { $Manifest.homepage }

  # A string is either 'github' or a regex applied to the homepage.
  if ($checkver -is [string]) {
    $url = if ($checkver -eq 'github') { $checkverHosts.github } else { $homepage }
    if ($url) { [pscustomobject]@{ Field = 'checkver'; Url = $url } }
    return
  }

  if ($checkver.PSObject.Properties['url']) {
    [pscustomobject]@{ Field = 'checkver'; Url = $checkver.url }
    return
  }

  $shorthands = @($checkverHosts.Keys | Where-Object { $checkver.PSObject.Properties[$_] })
  foreach ($shorthand in $shorthands) {
    [pscustomobject]@{ Field = 'checkver'; Url = $checkverHosts[$shorthand] }
  }
  # No url and no shorthand: Scoop applies the regex to the homepage.
  if ($shorthands.Count -eq 0 -and $homepage) {
    [pscustomobject]@{ Field = 'checkver'; Url = $homepage }
  }
}

<#
.SYNOPSIS
  Returns the URLs of an app's mirrors in mirrors.psd1.
#>
function Get-MirrorUrl {
  param (
    [Parameter(Mandatory = $true)] [string] $Name,
    $Mirrors
  )

  if ($null -eq $Mirrors) { return }
  # Hashtable keys from a .psd1 match case-insensitively, as app names do in Scoop.
  if (-not $Mirrors.ContainsKey($Name)) { return }

  foreach ($mirror in $Mirrors[$Name]) {
    foreach ($key in '64bit', '32bit', 'arm64', 'url') {
      if (-not $mirror.ContainsKey($key)) { continue }
      foreach ($url in @($mirror[$key])) {
        [pscustomobject]@{ Field = "mirror $($mirror.name)"; Url = $url }
      }
    }
  }
}

<#
.SYNOPSIS
  Turns a manifest URL into a Uri, or returns nothing if it has no usable host.
#>
function ConvertTo-Endpoint {
  param (
    [Parameter(Mandatory = $true)] [string] $Url
  )

  # Scoop's '#/name.ext' suffix only renames the downloaded file.
  $clean = ($Url -split '#', 2)[0]
  $uri = $null
  if (-not [Uri]::TryCreate($clean, [UriKind]::Absolute, [ref] $uri)) { return }
  if ($uri.Scheme -notin 'http', 'https') { return }
  # Autoupdate URLs may hold variables such as $version; a variable in the host cannot be checked.
  if ($uri.Host -match '\$') { return }
  $uri
}

<#
.SYNOPSIS
  Groups all URLs of the selected manifests by scheme, host and port.
#>
function Get-Endpoint {
  $mirrors = if (Test-Path $mirrorsFile) { Import-PowerShellDataFile $mirrorsFile } else { $null }
  $endpoints = @{}

  $files = Get-ChildItem $bucketDir -Filter '*.json' |
    Where-Object { $name = $_.BaseName; @($App | Where-Object { $name -like $_ }).Count -gt 0 }

  foreach ($file in $files) {
    $manifest = Get-Content $file.FullName -Raw | ConvertFrom-Json
    $urls = @(Get-ManifestUrl $manifest) + @(Get-MirrorUrl $file.BaseName $mirrors)

    foreach ($entry in $urls) {
      $uri = ConvertTo-Endpoint ([string] $entry.Url)
      if ($null -eq $uri) { continue }

      $key = '{0}://{1}:{2}' -f $uri.Scheme, $uri.Host, $uri.Port
      if (-not $endpoints.ContainsKey($key)) {
        $endpoints[$key] = [pscustomobject]@{
          Scheme = $uri.Scheme
          Host   = $uri.Host
          Port   = $uri.Port
          Uses   = [System.Collections.Generic.SortedSet[string]]::new()
        }
      }
      [void] $endpoints[$key].Uses.Add("$($file.BaseName) ($($entry.Field))")
    }
  }
  $endpoints.Values | Sort-Object Host, Port
}

# Rules that turn a probe result into findings, checked in order; the worst status wins.
# Each test gets the probe result as $_ and the time left until the certificate expires as $daysLeft.
$rules = @(
  @{ Status = 'FAIL'; Test = { -not $_.Handshake }; Note = { $_.Error } }
  @{ Status = 'FAIL'; Test = { $_.Handshake -and $daysLeft -lt 0 }; Note = { 'certificate expired' } }
  @{
    Status = 'FAIL'
    Test   = { $_.Handshake -and $_.PolicyErrors -ne 'None' }
    Note   = { "not trusted: $($_.PolicyErrors) $($_.ChainStatus)".Trim() }
  }
  @{ Status = 'WARN'; Test = { $_.Protocol -in 'Ssl2', 'Ssl3', 'Tls', 'Tls11' }; Note = { "old protocol $($_.Protocol)" } }
  @{
    Status = 'WARN'
    Test   = { $_.Handshake -and $daysLeft -ge 0 -and $daysLeft -lt $WarnDays }
    Note   = { "certificate expires in $daysLeft days" }
  }
)

$severity = @{ OK = 0; WARN = 1; FAIL = 2; MITM = 3 }

<#
.SYNOPSIS
  Tells whether every manifest uses this endpoint only as its homepage.
.DESCRIPTION
  Such a host breaks no install or update when it fails: Scoop never downloads from it. Its
  failure is then a WARN, still shown in the table and the annotations, but it does not fail the
  run (a project site that is down for days would otherwise turn the workflow red every day).
#>
function Test-HomepageOnly {
  param (
    [Parameter(Mandatory = $true)] $Endpoint
  )

  $uses = @($Endpoint.Uses)
  if ($uses.Count -eq 0) { return $false }
  @($uses | Where-Object { $_ -notlike '* (homepage)' }).Count -eq 0
}

<#
.SYNOPSIS
  Probes one endpoint and returns its row for the report.
#>
function Test-Endpoint {
  param (
    [Parameter(Mandatory = $true)] $Endpoint
  )

  $row = [ordered]@{
    Status  = 'OK'
    Host    = $Endpoint.Host
    Port    = $Endpoint.Port
    TLS     = ''
    Issuer  = ''
    Root    = ''
    Expires = ''
    Note    = ''
    Apps    = @($Endpoint.Uses) -join '; '
  }

  # Plain HTTP has no TLS to check; a download over it is only protected by the manifest's hash.
  if ($Endpoint.Scheme -eq 'http') {
    $row.Status = 'WARN'
    $row.Note = 'plain HTTP'
    return [pscustomobject] $row
  }

  $probe = [GesuTlsProbe]::Probe($Endpoint.Host, $Endpoint.Port, $TimeoutSec * 1000)
  $attempts = 1
  # Only a missing handshake is retried: a bad certificate stays bad on the next try.
  while (-not $probe.Handshake -and $attempts -le $Retries) {
    Write-Verbose "Retrying $($Endpoint.Host):$($Endpoint.Port) in $RetryDelaySec s: $($probe.Error)"
    Start-Sleep -Seconds $RetryDelaySec
    $probe = [GesuTlsProbe]::Probe($Endpoint.Host, $Endpoint.Port, $TimeoutSec * 1000)
    $attempts++
  }
  $daysLeft = [int] [Math]::Floor(($probe.NotAfter - [DateTime]::UtcNow).TotalDays)

  $row.TLS = $probe.Protocol
  $row.Issuer = $probe.Issuer
  $row.Root = $probe.Root
  if ($probe.Handshake) { $row.Expires = '{0:yyyy-MM-dd} ({1} d)' -f $probe.NotAfter, $daysLeft }

  $notes = foreach ($rule in $rules) {
    $hit = $probe | ForEach-Object $rule.Test
    if (-not $hit) { continue }
    if ($severity[$rule.Status] -gt $severity[$row.Status]) { $row.Status = $rule.Status }
    $probe | ForEach-Object $rule.Note
  }
  # Say when a host needed more than one try: a host that keeps needing retries is worth a look.
  if ($attempts -gt 1) {
    $notes = @($notes) + $(if ($probe.Handshake) { "passed on attempt $attempts" } else { "all $attempts attempts" })
  }
  if ($row.Status -eq 'FAIL' -and (Test-HomepageOnly $Endpoint)) {
    $row.Status = 'WARN'
    $notes = @($notes) + 'homepage only: installs and updates are not affected'
  }
  $row.Note = @($notes) -join '; '
  [pscustomobject] $row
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
function Write-GitHubReport {
  param (
    [Parameter(Mandatory = $true)] [object[]] $Results
  )

  if (-not $env:GITHUB_ACTIONS) { return }

  $annotationLevel = @{ MITM = 'error'; FAIL = 'error'; WARN = 'warning' }
  foreach ($result in $Results) {
    if (-not $annotationLevel.ContainsKey($result.Status)) { continue }
    $title = ConvertTo-AnnotationText "TLS: $($result.Host)" -Property
    $message = ConvertTo-AnnotationText "$($result.Note). Used by: $($result.Apps)"
    Write-Host "::$($annotationLevel[$result.Status]) title=$title::$message"
  }

  if (-not $env:GITHUB_STEP_SUMMARY) { return }

  $cell = { param($text) ([string] $text) -replace '\|', '\|' }
  $lines = @(
    '## TLS check'
    ''
    "Checked from a GitHub-hosted runner ($env:RUNNER_OS), outside Russia: a host that fails here is broken on its own side;"
    'a host that fails only on your PC is blocked or filtered on the way. Revocation is not checked.'
    ''
    '| Status | Host | TLS | Issuer | Root | Expires | Note | Used by |'
    '|---|---|---|---|---|---|---|---|'
  )
  foreach ($result in $Results) {
    $hostPort = if ($result.Port -in 80, 443) { $result.Host } else { "$($result.Host):$($result.Port)" }
    $lines += '| {0} | `{1}` | {2} | {3} | {4} | {5} | {6} | {7} |' -f $result.Status, $hostPort,
      $result.TLS, (& $cell $result.Issuer), (& $cell $result.Root), $result.Expires, (& $cell $result.Note), (& $cell $result.Apps)
  }
  $lines | Out-File $env:GITHUB_STEP_SUMMARY -Append -Encoding utf8
}

<#
.SYNOPSIS
  Returns the path of the baseline results: -Baseline, or the latest CI artifact with -CompareWithCI.
#>
function Get-BaselinePath {
  if (-not $CompareWithCI) { return $Baseline }
  if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw '-CompareWithCI needs the gh CLI (scoop install gh, then gh auth login).' }
  $dir = Join-Path ([IO.Path]::GetTempPath()) ('gesu-tls-' + [guid]::NewGuid().ToString('N'))
  # Without a run ID, gh takes the latest artifact of that name.
  gh run download --repo Gesugao-san/scoop-bucket --name tls-results --dir $dir | Out-Host
  if ($LASTEXITCODE) { throw "gh could not download the 'tls-results' artifact." }
  return Join-Path $dir 'tls-results.json'
}

# How a host compares with its baseline row, checked in order; the first that matches applies.
# Each test gets the current row as $_ and the baseline row as $base.
$baselineRules = @(
  @{
    Test   = { $_.Root -and $base.Root -and $_.Root -ne $base.Root }
    Status = 'MITM'
    Note   = { "root differs from the baseline: here '$($_.Root)', there '$($base.Root)'" }
  }
  @{
    Test   = { $_.Status -eq 'FAIL' -and -not $_.Root -and $base.Root }
    Status = $null
    Note   = { 'fails only here: blocked or filtered on the way' }
  }
)

<#
.SYNOPSIS
  Compares each result with the same host in the baseline results and marks the differences.
#>
function Compare-WithBaseline([object[]] $Results, [string] $Path) {
  $byHost = @{}
  foreach ($row in @(Get-Content $Path -Raw -Encoding utf8 | ConvertFrom-Json)) { $byHost["$($row.Host):$($row.Port)"] = $row }
  foreach ($result in $Results) {
    $base = $byHost["$($result.Host):$($result.Port)"]
    if (-not $base) { continue }
    $rule = $baselineRules | Where-Object { $result | ForEach-Object $_.Test } | Select-Object -First 1
    if (-not $rule) { continue }
    if ($rule.Status) { $result.Status = $rule.Status }
    $result.Note = @(@($result.Note) + ($result | ForEach-Object $rule.Note) | Where-Object { $_ }) -join '; '
  }
}

$endpoints = @(Get-Endpoint)
if ($endpoints.Count -eq 0) {
  Write-Warning "No URLs found for: $($App -join ', ')"
  return
}

$results = @(
  @(
    foreach ($endpoint in $endpoints) {
      Write-Verbose "Checking $($endpoint.Scheme)://$($endpoint.Host):$($endpoint.Port)"
      Test-Endpoint $endpoint
    }
  )
)

$baselinePath = Get-BaselinePath
if ($baselinePath) { Compare-WithBaseline $results $baselinePath }
$results = @($results | Sort-Object @{ Expression = { $severity[$_.Status] }; Descending = $true }, Host)

Write-GitHubReport $results
$results

$failed = @($results | Where-Object Status -In 'FAIL', 'MITM').Count
if ($FailOnError -and $failed -gt 0) {
  Write-Host "$failed host(s) failed the TLS check."
  exit 1
}
