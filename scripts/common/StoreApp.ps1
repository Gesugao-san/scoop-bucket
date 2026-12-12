<#
.SYNOPSIS
  Finds, downloads and installs a Microsoft Store app and its frameworks from Microsoft's own delivery service.

.DESCRIPTION
  The Microsoft Store downloads apps through the Windows Update delivery service (FE3,
  fe3.delivery.mp.microsoft.com). This script talks to the same service, the way the Store does:

    1. GetCookie, then SyncUpdates for the app's category (WuCategoryId from the Store catalog):
       the answer lists every package of the app and of the frameworks it uses, with file names,
       sizes and SHA-256 digests;
    2. GetExtendedUpdateInfo2 for the chosen package: a short-lived download link;
    3. the file is downloaded and its SHA-256 compared with the digest from step 1;
    4. Add-AppxPackage installs it; Windows checks Microsoft's signature on the package itself.

  The frameworks a package needs are read from its own AppxManifest.xml; a framework is downloaded
  only when Windows has none of that name and architecture at the required version or newer.

  FE3 is not documented by Microsoft for this use: if Microsoft changes it, this script stops with
  an error and installs nothing.

.PARAMETER CategoryId
  The app's WuCategoryId (Store catalog: displaycatalog.mp.microsoft.com, FulfillmentData).

.PARAMETER Name
  The package identity name, such as Microsoft.WindowsCalculator.

.PARAMETER Version
  The app version to install (the version of the packages inside the bundle, such as 11.2607.0.0).

.PARAMETER Latest
  Only print the newest app version FE3 offers, as '<version>' (for Scoop's checkver).

.PARAMETER WorkDir
  A folder for the downloads; they are deleted at the end.

.OUTPUTS
  [string[]] One line per step, for the manifest to show; with -Latest, the version only.
#>
[CmdletBinding(DefaultParameterSetName = 'Install')]
param(
  [Parameter(Mandatory)] [string] $CategoryId,
  [Parameter(Mandatory)] [string] $Name,
  [Parameter(Mandatory, ParameterSetName = 'Install')] [string] $Version,
  [Parameter(Mandatory, ParameterSetName = 'Install')] [string] $WorkDir,
  [Parameter(Mandatory, ParameterSetName = 'Latest')] [switch] $Latest
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$Fe3 = 'https://fe3.delivery.mp.microsoft.com/ClientWebService/client.asmx'
$Ns = 'http://www.microsoft.com/SoftwareDistribution/Server/ClientWebService'
# What a Windows 11 desktop reports; FE3 picks packages that fit it.
$DeviceAttributes = 'BranchReadinessLevel=CB;CurrentBranch=rs_prerelease;FlightRing=Retail;AttrDataVer=21;' +
  'InstallLanguage=en-US;OSUILocale=en-US;InstallationType=Client;OSSkuId=48;App=WU;AppVer=10.0.22621.1;' +
  'OSArchitecture=AMD64;IsFlightingEnabled=0;TelemetryLevel=1;OSVersion=10.0.22621.1;DeviceFamily=Windows.Desktop;'
# Update IDs FE3 expects a client to report as installed before it returns Store packages.
$KnownIds = 1, 2, 3, 11, 19, 544, 549, 2359974, 2359977, 5169044, 8788830, 23110993, 23110994, 54341900, 54343656,
  59830006, 59830007, 59830008, 60484010, 62450018, 62450019, 62450020, 66027979, 66053150, 97657898, 98822896,
  98959022, 98959023, 98959024, 98959025, 98959026, 104433538, 104900364, 105489019, 117765322, 129905029,
  130040031, 132387090, 132393049, 133399034, 138537048, 140377312, 143747671, 158941041, 158941042, 158941043,
  158941044, 159123858, 159130928, 164836897, 164847386, 164848327, 164852241, 164852246, 164852252, 164852253

<#
.SYNOPSIS
  Sends one SOAP request to FE3 and returns the answer with its escaped XML decoded.
#>
function Invoke-Fe3([string] $Url, [string] $Action, [string] $Body) {
  $now = [DateTime]::UtcNow
  $envelope = @"
<s:Envelope xmlns:a="http://www.w3.org/2005/08/addressing" xmlns:s="http://www.w3.org/2003/05/soap-envelope"><s:Header><a:Action s:mustUnderstand="1">$Ns/$Action</a:Action><a:MessageID>urn:uuid:$([guid]::NewGuid())</a:MessageID><a:To s:mustUnderstand="1">$Url</a:To><o:Security s:mustUnderstand="1" xmlns:o="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd"><Timestamp xmlns="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd"><Created>$($now.ToString('s'))Z</Created><Expires>$($now.AddMinutes(5).ToString('s'))Z</Expires></Timestamp><wuws:WindowsUpdateTicketsToken wsu:id="ClientMSA" xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd" xmlns:wuws="http://schemas.microsoft.com/msus/2014/10/WindowsUpdateAuthorization"><TicketType Name="AAD" Version="1.0" Policy="MBI_SSL"></TicketType></wuws:WindowsUpdateTicketsToken></o:Security></s:Header><s:Body>$Body</s:Body></s:Envelope>
"@
  $answer = Invoke-WebRequest -Uri $Url -Method Post -Body $envelope -ContentType 'application/soap+xml; charset=utf-8' -UseBasicParsing
  return [Net.WebUtility]::HtmlDecode($answer.Content)
}

<#
.SYNOPSIS
  Asks FE3 for every package in the category: name with version and architecture, update ID, file, size, SHA-256.
#>
function Get-Fe3Package {
  $cookieAnswer = Invoke-Fe3 -Url $Fe3 -Action 'GetCookie' -Body "<GetCookie xmlns=`"$Ns`"><oldCookie></oldCookie><lastChange>2015-10-21T17:01:07.1472913Z</lastChange><currentTime>$([DateTime]::UtcNow.ToString('s'))Z</currentTime><protocolVersion>1.40</protocolVersion></GetCookie>"
  if ($cookieAnswer -notmatch '<EncryptedData>(?<c>[^<]+)</EncryptedData>') { throw 'FE3 sent no cookie: the Store delivery service changed or is unreachable.' }
  $cookie = $Matches.c
  $ids = ($KnownIds | ForEach-Object { "<int>$_</int>" }) -join ''
  $body = "<SyncUpdates xmlns=`"$Ns`"><cookie><Expiration>2045-03-11T02:02:48Z</Expiration><EncryptedData>$cookie</EncryptedData></cookie><parameters><ExpressQuery>false</ExpressQuery><InstalledNonLeafUpdateIDs>$ids</InstalledNonLeafUpdateIDs><OtherCachedUpdateIDs></OtherCachedUpdateIDs><SkipSoftwareSync>false</SkipSoftwareSync><NeedTwoGroupOutOfScopeUpdates>true</NeedTwoGroupOutOfScopeUpdates><FilterAppCategoryIds><CategoryIdentifier><Id>$CategoryId</Id></CategoryIdentifier></FilterAppCategoryIds><TreatAppCategoryIdsAsInstalled>true</TreatAppCategoryIdsAsInstalled><AlsoPerformRegularSync>false</AlsoPerformRegularSync><ComputerSpec/><ExtendedUpdateInfoParameters><XmlUpdateFragmentTypes><XmlUpdateFragmentType>Extended</XmlUpdateFragmentType></XmlUpdateFragmentTypes><Locales><string>en-US</string><string>en</string></Locales></ExtendedUpdateInfoParameters><ClientPreferredLanguages><string>en-US</string></ClientPreferredLanguages><ProductsParameters><SyncCurrentVersionOnly>false</SyncCurrentVersionOnly><DeviceAttributes>$DeviceAttributes</DeviceAttributes><CallerAttributes>Interactive=1;IsSeeker=0;</CallerAttributes><Products/></ProductsParameters></parameters></SyncUpdates>"
  $sync = Invoke-Fe3 -Url $Fe3 -Action 'SyncUpdates' -Body $body

  return ConvertFrom-Fe3Sync $sync
}

<#
.SYNOPSIS
  Reads the packages out of a SyncUpdates answer.
.DESCRIPTION
  The answer lists each package twice: an UpdateInfo block with its update ID and
  package name (and, for a bundle, the packages inside it), and an Update block with its file, size and SHA-256.
#>
function ConvertFrom-Fe3Sync([string] $Sync) {
  $identity = @{}
  $files = @{}
  foreach ($block in ($Sync -split '<UpdateInfo>|<Update>' | Select-Object -Skip 1)) {
    if ($block -notmatch '^<ID>\d+</ID>') { continue }
    if ($block -match '<UpdateIdentity UpdateID="(?<uid>[^"]+)" RevisionNumber="(?<rev>\d+)"' ) {
      $uid = $Matches.uid; $rev = $Matches.rev
      if ($block -match 'PackageMoniker="(?<moniker>[^"]+)"') {
        $moniker = $Matches.moniker
        $inner = if ($block -match '"content\.bundledPackages":\[(?<inner>[^\]]*)\]') { @([regex]::Matches($Matches.inner, '"([^"]+)"') | ForEach-Object { $_.Groups[1].Value }) } else { @() }
        $identity[$moniker] = @{ UpdateId = $uid; Revision = $rev; Inner = $inner }
      }
    }
    if ($block -match '<File FileName="(?<file>[^"]+)"[^>]*Size="(?<size>\d+)"[^>]*InstallerSpecificIdentifier="(?<moniker>[^"]+)"><AdditionalDigest Algorithm="SHA256">(?<sha>[^<]+)</AdditionalDigest>') {
      $files[$Matches.moniker] = @{ File = $Matches.file; Size = [long] $Matches.size; Sha = $Matches.sha }
    }
  }
  foreach ($moniker in $files.Keys) {
    $known = $identity[$moniker]
    if (!$known) { continue }
    $parts = $moniker -split '_'
    [pscustomobject]@{
      Moniker  = $moniker
      Name     = $parts[0]
      Version  = [version] $parts[1]
      Arch     = $parts[2]
      Inner    = $known.Inner
      File     = $files[$moniker].File
      Size     = $files[$moniker].Size
      Sha256   = ([BitConverter]::ToString([Convert]::FromBase64String($files[$moniker].Sha)) -replace '-', '').ToLowerInvariant()
      UpdateId = $known.UpdateId
      Revision = $known.Revision
    }
  }
}

<#
.SYNOPSIS
  Asks FE3 for a short-lived download link of one package.
#>
function Get-Fe3Url($Package) {
  $secured = "$Fe3/secured"
  $body = "<GetExtendedUpdateInfo2 xmlns=`"$Ns`"><updateIDs><UpdateIdentity><UpdateID>$($Package.UpdateId)</UpdateID><RevisionNumber>$($Package.Revision)</RevisionNumber></UpdateIdentity></updateIDs><infoTypes><XmlUpdateFragmentType>FileUrl</XmlUpdateFragmentType><XmlUpdateFragmentType>FileDecryption</XmlUpdateFragmentType></infoTypes><deviceAttributes>$DeviceAttributes</deviceAttributes></GetExtendedUpdateInfo2>"
  $answer = Invoke-Fe3 -Url $secured -Action 'GetExtendedUpdateInfo2' -Body $body
  $base = [IO.Path]::GetFileNameWithoutExtension($Package.File)
  $url = [regex]::Matches($answer, '<Url>([^<]+)</Url>') | ForEach-Object { $_.Groups[1].Value } | Where-Object { $_ -like "*/$base*" } | Select-Object -First 1
  if (!$url) { throw "FE3 gave no download link for $($Package.Moniker)." }
  return $url
}

<#
.SYNOPSIS
  Downloads one package into the work folder and checks its SHA-256 against FE3's digest.
#>
function Save-Fe3Package($Package) {
  $path = Join-Path $WorkDir ($Package.Moniker + [IO.Path]::GetExtension($Package.File))
  Invoke-WebRequest -Uri (Get-Fe3Url $Package) -OutFile $path -UseBasicParsing
  $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($hash -ne $Package.Sha256) { throw "$($Package.Moniker): SHA-256 $hash does not match Microsoft's $($Package.Sha256)." }
  return $path
}

<#
.SYNOPSIS
  Lists the frameworks a package needs for one architecture: Name and MinVersion from its AppxManifest.xml.
.DESCRIPTION
  A plain .msix/.appx has AppxManifest.xml at its root; a bundle has it inside the package for that architecture.
#>
function Get-BundleDependency([string] $Bundle, [string] $Arch) {
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $zip = [IO.Compression.ZipFile]::OpenRead($Bundle)
  try {
    $own = $zip.GetEntry('AppxManifest.xml')
    if ($own) {
      $reader = New-Object IO.StreamReader($own.Open())
      [xml] $manifest = $reader.ReadToEnd()
      $reader.Dispose()
      return $manifest.Package.Dependencies.PackageDependency | ForEach-Object { [pscustomobject]@{ Name = $_.Name; MinVersion = [version] $_.MinVersion } }
    }
    $inner = $zip.Entries | Where-Object { $_.Name -match "_$Arch\.(msix|appx)$" } | Select-Object -First 1
    if (!$inner) { $inner = $zip.Entries | Where-Object { $_.Name -match "\.(msix|appx)$" -and $_.Name -notmatch 'language|scale' } | Select-Object -First 1 }
    $stream = New-Object IO.MemoryStream
    $inner.Open().CopyTo($stream)
    $innerZip = New-Object IO.Compression.ZipArchive($stream)
    $reader = New-Object IO.StreamReader($innerZip.GetEntry('AppxManifest.xml').Open())
    [xml] $manifest = $reader.ReadToEnd()
    $reader.Dispose(); $innerZip.Dispose()
  } finally { $zip.Dispose() }
  return $manifest.Package.Dependencies.PackageDependency | ForEach-Object { [pscustomobject]@{ Name = $_.Name; MinVersion = [version] $_.MinVersion } }
}

$all = @(Get-Fe3Package)
if (!$all) { throw 'FE3 listed no packages: the Store delivery service changed or is unreachable.' }
# An app ships either as a bundle (the app version is that of the packages inside) or, since some apps
# dropped bundles (OpenAI.Codex in December 2026), as one plain package per architecture.
$bundles = @($all | Where-Object { $_.Name -eq $Name -and $_.Inner.Count })
$withVersion = if ($bundles) {
  $bundles | ForEach-Object {
    $inner = $_.Inner | Select-Object -First 1
    $_ | Add-Member -NotePropertyName AppVersion -NotePropertyValue ([version] ($inner -split '_')[1]) -PassThru
  }
} else {
  $all | Where-Object { $_.Name -eq $Name -and $_.Arch -ne 'neutral' } | ForEach-Object {
    $_ | Add-Member -NotePropertyName AppVersion -NotePropertyValue $_.Version -PassThru
  }
}
if (!$withVersion) { throw "FE3 lists packages, but none named ${Name}: the app's name or category changed." }

if ($Latest) {
  ($withVersion | Sort-Object AppVersion -Descending | Select-Object -First 1).AppVersion.ToString()
  return
}

$arch = @{ 'AMD64' = 'x64'; 'x86' = 'x86'; 'ARM64' = 'arm64' }[$env:PROCESSOR_ARCHITECTURE]
if ($env:PROCESSOR_ARCHITEW6432) { $arch = @{ 'AMD64' = 'x64'; 'ARM64' = 'arm64' }[$env:PROCESSOR_ARCHITEW6432] }
$installed = Get-AppxPackage -Name $Name | Where-Object { !$_.IsFramework } | Sort-Object Version -Descending | Select-Object -First 1
if ($installed -and [version] $installed.Version -ge [version] $Version) { "$Name $($installed.Version) is already installed: nothing to do."; return }

$bundle = $withVersion | Where-Object { $_.AppVersion -eq [version] $Version -and ($_.Inner.Count -or $_.Arch -eq $arch) } | Select-Object -First 1
if (!$bundle) { throw "FE3 does not offer $Name $Version (newest: $(($withVersion | Sort-Object AppVersion -Descending | Select-Object -First 1).AppVersion))." }

New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null
"Downloading $($bundle.Moniker) ($([math]::Round($bundle.Size / 1MB, 1)) MB) from Microsoft..."
$bundlePath = Save-Fe3Package $bundle

$dependencyPaths = @()
foreach ($dependency in Get-BundleDependency $bundlePath $arch) {
  $have = Get-AppxPackage -Name $dependency.Name | Where-Object { $_.Architecture -eq $arch -and [version] $_.Version -ge $dependency.MinVersion }
  if ($have) { "$($dependency.Name): $(($have | Select-Object -First 1).Version) is installed."; continue }
  $framework = $all | Where-Object { $_.Name -eq $dependency.Name -and $_.Arch -eq $arch -and $_.Version -ge $dependency.MinVersion } | Sort-Object Version -Descending | Select-Object -First 1
  if (!$framework) { throw "$($dependency.Name) $($dependency.MinVersion) or newer ($arch) is needed, but FE3 does not offer it." }
  "Downloading $($framework.Moniker)..."
  $dependencyPaths += Save-Fe3Package $framework
}

"Installing $Name $Version..."
if ($dependencyPaths) { Add-AppxPackage -Path $bundlePath -DependencyPath $dependencyPaths -ForceApplicationShutdown }
else { Add-AppxPackage -Path $bundlePath -ForceApplicationShutdown }
"$Name $Version installed."
