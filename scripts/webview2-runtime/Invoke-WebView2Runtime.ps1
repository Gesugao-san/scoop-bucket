<#
.SYNOPSIS
  Checks, debloats, registers and unregisters Microsoft's Fixed Version WebView2 Runtime for the
  WebView2-Runtime and WebView2-Runtime-Debloated packages of the gesu Scoop bucket.

.DESCRIPTION
  A Fixed Version runtime is a plain folder; apps use it instead of the Evergreen runtime (which
  MicrosoftEdgeUpdate installs and updates) only when told where it is. This script tells them through
  Microsoft's own machine-wide policy, BrowserExecutableFolder, with the value name '*' (every app):
    HKLM\SOFTWARE\Policies\Microsoft\Edge\WebView2\BrowserExecutableFolder  *  =  <app root>\current
  and gives 'ALL APPLICATION PACKAGES' and 'ALL RESTRICTED APPLICATION PACKAGES' read and execute rights
  on the package folder, which Microsoft requires because WebView2 120 and later runs its renderer in an
  AppContainer. The rights are inheritable, so every later version folder gets them too.

  Actions:
    Check       Before install: stops when WEBVIEW2_BROWSER_EXECUTABLE_FOLDER is set (for example by
                extras/webview2), unless GESU_ALLOW_EXISTING is '1', because it is not documented which of
                the variable and the policy wins. Warns about the Evergreen runtime, which stays installed
                and is overridden, and about a per-user policy, which overrides this machine-wide one.
    Debloat     Removes the files listed in debloat.psd1 and every Locales\*.pak except en-US and the
                languages of the machine and of the installing user.
    Register    Sets the rights and the policy; with -Debloated also turns off the Experimentation and
                Configuration Service (ExperimentationAndConfigurationServiceControl = 0) and deletes the
                Evergreen runtime's SetupMetrics folders (its installer's metrics).
    Unregister  Removes the policy values this package set (only when they still point into it).
    Status      Prints what WebView2 apps on this machine will load; the Scoop Apps shortcut shows it.

  Messages never contain the user profile path: it is replaced with %USERPROFILE%.

.PARAMETER Action
  Check, Debloat, Register, Unregister or Status.

.PARAMETER AppRoot
  The package's folder (Scoop's apps\<app>), parent of the version folders and of 'current'.

.PARAMETER RuntimePath
  The version folder that holds msedgewebview2.exe. Debloat only.

.PARAMETER ListPath
  Path to debloat.psd1. Debloat only.

.PARAMETER Debloated
  Register and Unregister: also manage the Debloated package's extra policy.

.OUTPUTS
  Objects with Level ('info' or 'warn') and Text, which the manifest passes to Scoop's info and warn.

.EXAMPLE
  .\Invoke-WebView2Runtime.ps1 -Action Register -AppRoot "$env:ProgramData\scoop\apps\WebView2-Runtime"
#>

[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [ValidateSet('Check', 'Debloat', 'Register', 'Unregister', 'Status')]
  [string] $Action,

  [string] $AppRoot,

  [string] $RuntimePath,

  [string] $ListPath,

  [switch] $Debloated
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$PolicyRoot = 'SOFTWARE\Policies\Microsoft\Edge\WebView2'
$FolderKey = "$PolicyRoot\BrowserExecutableFolder"
$EcsValue = 'ExperimentationAndConfigurationServiceControl'
$EvergreenGuid = '{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}'
$EnvName = 'WEBVIEW2_BROWSER_EXECUTABLE_FOLDER'
# ALL APPLICATION PACKAGES, ALL RESTRICTED APPLICATION PACKAGES.
$AppContainerSids = 'S-1-15-2-1', 'S-1-15-2-2'

<#
.SYNOPSIS
  Returns a message object for the manifest, with the user profile path hidden.
#>
function ConvertTo-Message {
  param([string] $Level, [string] $Text)

  $hidden = $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
  [pscustomobject]@{ Level = $Level; Text = $hidden }
}

<#
.SYNOPSIS
  Returns the value of a registry value, or $null when the key or the value is missing.
#>
function Get-RegistryValue {
  param([Microsoft.Win32.RegistryKey] $Hive, [string] $Key, [string] $Name)

  $handle = $Hive.OpenSubKey($Key)
  if (!$handle) { return $null }
  try { $handle.GetValue($Name) } finally { $handle.Dispose() }
}

<#
.SYNOPSIS
  Returns the Evergreen runtime's version ('pv'), or $null when it is not installed.
#>
function Get-EvergreenVersion {
  $paths = @(
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\$EvergreenGuid"
    "HKLM:\SOFTWARE\Microsoft\EdgeUpdate\Clients\$EvergreenGuid"
    "HKCU:\Software\Microsoft\EdgeUpdate\Clients\$EvergreenGuid"
  )
  # StrictMode: a key without 'pv' (left behind by an uninstall) must not throw, so read the property by name.
  $paths |
    ForEach-Object { Get-ItemProperty -Path $_ -ErrorAction SilentlyContinue } |
    ForEach-Object { $_.PSObject.Properties['pv'] } |
    Where-Object { $_ } |
    ForEach-Object { $_.Value } |
    Where-Object { $_ -and $_ -ne '0.0.0.0' } |
    Select-Object -First 1
}

<#
.SYNOPSIS
  Returns the language pack names to keep: en-US plus the machine's and the user's languages, each
  also by its neutral name (ru-RU keeps ru.pak, since Chromium ships 'ru' rather than 'ru-RU').
#>
function Get-KeptLocale {
  $cultures = @(
    'en-US'
    [Globalization.CultureInfo]::InstalledUICulture.Name
    [Globalization.CultureInfo]::CurrentUICulture.Name
    [Globalization.CultureInfo]::CurrentCulture.Name
  ) | Where-Object { $_ }
  $names = foreach ($culture in $cultures) {
    $culture
    $culture.Split('-')[0]
  }
  $names | Sort-Object -Unique
}

<#
.SYNOPSIS
  Deletes one file or folder of the runtime and returns the number of bytes freed.
#>
function Invoke-ItemRemoval {
  param([System.IO.FileSystemInfo] $Item)

  $size = if ($Item.PSIsContainer) {
    (Get-ChildItem -LiteralPath $Item.FullName -Recurse -File | Measure-Object Length -Sum).Sum
  } else {
    $Item.Length
  }
  Remove-Item -LiteralPath $Item.FullName -Recurse -Force
  [long]$size
}

<#
.SYNOPSIS
  Deletes the SetupMetrics folders of the Evergreen runtime, if any, and returns a message.

.DESCRIPTION
  Evergreen's installer (setup.exe, run by MicrosoftEdgeUpdate) writes its own metrics there as
  *.pma files, which the runtime adds to the usage statistics it may report to Microsoft. The folder
  comes back with each Evergreen update; this package deletes it on each of its own installs and updates.
#>
function Remove-EvergreenSetupMetric {
  $folders = @(
    "${env:ProgramFiles(x86)}\Microsoft\EdgeWebView\Application\SetupMetrics"
    "$env:ProgramFiles\Microsoft\EdgeWebView\Application\SetupMetrics"
    "$env:LOCALAPPDATA\Microsoft\EdgeWebView\Application\SetupMetrics"
  ) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Sort-Object -Unique
  foreach ($folder in $folders) {
    Remove-Item -LiteralPath $folder -Recurse -Force
    ConvertTo-Message info "Deleted the Evergreen runtime's installer metrics: $folder"
  }
}

function Invoke-Check {
  $machineEnv = [Environment]::GetEnvironmentVariable($EnvName, 'Machine')
  $userEnv = [Environment]::GetEnvironmentVariable($EnvName, 'User')
  $envValue = @($userEnv, $machineEnv) | Where-Object { $_ } | Select-Object -First 1
  if ($envValue -and $env:GESU_ALLOW_EXISTING -ne '1') {
    throw ("$EnvName is set to '$envValue' (by extras/webview2 or by hand). Which of that variable and this " +
      "package's machine-wide policy wins is not documented, so apps could load either runtime. Remove it " +
      "first ('scoop uninstall webview2' if it comes from extras/webview2, otherwise delete it in System " +
      "Properties > Environment Variables), or set `$env:GESU_ALLOW_EXISTING = '1' to keep both copies. " +
      "Scoop has already downloaded and unpacked the runtime: the next install cleans that up.") -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
  }
  if ($envValue) {
    ConvertTo-Message warn "$EnvName is set to '$envValue'; installing anyway (GESU_ALLOW_EXISTING). Apps may load that runtime instead of this one."
  }

  $userPolicy = Get-RegistryValue -Hive ([Microsoft.Win32.Registry]::CurrentUser) -Key $FolderKey -Name '*'
  if ($userPolicy) {
    ConvertTo-Message warn "A per-user BrowserExecutableFolder policy (HKCU, '*' = '$userPolicy') overrides this machine-wide one for the current user."
  }

  $evergreen = Get-EvergreenVersion
  if ($evergreen) {
    ConvertTo-Message warn ("The Evergreen WebView2 Runtime $evergreen stays installed: Windows 11 treats it as part of Windows, " +
      'and removing it is not supported. Apps that ask for the default runtime get this package instead, through the ' +
      'machine-wide policy. MicrosoftEdgeUpdate keeps updating Evergreen until it is turned off.')
  }
}

function Invoke-Debloat {
  if (!(Test-Path -LiteralPath (Join-Path $RuntimePath 'msedgewebview2.exe'))) {
    throw "msedgewebview2.exe was not found in '$RuntimePath'."
  }
  $list = Import-PowerShellDataFile -LiteralPath $ListPath
  $freed = 0L
  $count = 0
  foreach ($pattern in $list.Values | ForEach-Object { $_ }) {
    $folder = Split-Path $pattern
    $parent = if ($folder) { Join-Path $RuntimePath $folder } else { $RuntimePath }
    $leaf = Split-Path $pattern -Leaf
    foreach ($item in @(Get-ChildItem -LiteralPath $parent -Filter $leaf -Force -ErrorAction SilentlyContinue)) {
      $freed += Invoke-ItemRemoval $item
      $count++
    }
  }

  $kept = Get-KeptLocale
  $locales = Join-Path $RuntimePath 'Locales'
  $packs = @(Get-ChildItem -LiteralPath $locales -Filter '*.pak' -File -ErrorAction SilentlyContinue)
  foreach ($pack in $packs | Where-Object { $kept -notcontains $_.BaseName }) {
    $freed += Invoke-ItemRemoval $pack
    $count++
  }
  # Folders left empty (Installer\ held only copilot_setup.exe).
  Get-ChildItem -LiteralPath $RuntimePath -Directory -Recurse |
    Sort-Object { $_.FullName.Length } -Descending |
    Where-Object { !(Get-ChildItem -LiteralPath $_.FullName -Force) } |
    ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force }

  $left = (@(Get-ChildItem -LiteralPath $locales -Filter '*.pak' -File -ErrorAction SilentlyContinue) | ForEach-Object BaseName) -join ', '
  ConvertTo-Message info ('Debloated: removed {0} files and folders ({1:N0} MB); languages kept: {2}.' -f $count, ($freed / 1MB), $left)
}

function Invoke-Register {
  if (!$AppRoot -or !(Test-Path -LiteralPath $AppRoot)) { throw "Package folder '$AppRoot' was not found." }

  foreach ($sid in $AppContainerSids) {
    $output = & icacls.exe $AppRoot /grant "*${sid}:(OI)(CI)(RX)" /C /Q 2>&1
    if ($LASTEXITCODE -ne 0) { throw "icacls failed to grant read rights to $sid on '$AppRoot': $output" }
  }

  $current = Join-Path $AppRoot 'current'
  $key = [Microsoft.Win32.Registry]::LocalMachine.CreateSubKey($FolderKey)
  try { $key.SetValue('*', $current, 'String') } finally { $key.Dispose() }

  if ($Debloated) {
    $root = [Microsoft.Win32.Registry]::LocalMachine.CreateSubKey($PolicyRoot)
    try { $root.SetValue($EcsValue, 0, 'DWord') } finally { $root.Dispose() }
    Remove-EvergreenSetupMetric
  }
  ConvertTo-Message info "WebView2 apps on this machine now load the runtime in '$current' (policy BrowserExecutableFolder, '*'). Apps that are running keep their runtime until restarted."
}

function Invoke-Unregister {
  $removed = $false
  $key = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($FolderKey, $true)
  if ($key) {
    try {
      $value = $key.GetValue('*')
      # Compare with the trailing backslash: WebView2-Runtime must not match WebView2-Runtime-Debloated.
      if ($value -and "$value\".StartsWith("$($AppRoot.TrimEnd('\'))\", [StringComparison]::OrdinalIgnoreCase)) {
        $key.DeleteValue('*')
        $removed = $true
      }
    } finally { $key.Dispose() }
  }
  if ($Debloated) {
    $root = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($PolicyRoot, $true)
    if ($root) {
      try { if ($root.GetValue($EcsValue) -eq 0) { $root.DeleteValue($EcsValue) } } finally { $root.Dispose() }
    }
  }
  # Leave no empty policy keys behind.
  foreach ($path in $FolderKey, $PolicyRoot) {
    $handle = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($path)
    if (!$handle) { continue }
    $empty = $handle.ValueCount -eq 0 -and $handle.SubKeyCount -eq 0
    $handle.Dispose()
    if ($empty) { [Microsoft.Win32.Registry]::LocalMachine.DeleteSubKey($path) }
  }
  if (!$removed) { return ConvertTo-Message info 'The BrowserExecutableFolder policy did not point to this package: left as it is.' }
  $evergreen = Get-EvergreenVersion
  $next = if ($evergreen) { "the Evergreen runtime $evergreen" } else { 'no runtime: install one before starting WebView2 apps' }
  ConvertTo-Message info "Removed the BrowserExecutableFolder policy; WebView2 apps get $next."
}

function Invoke-Status {
  $policy = Get-RegistryValue -Hive ([Microsoft.Win32.Registry]::LocalMachine) -Key $FolderKey -Name '*'
  $userPolicy = Get-RegistryValue -Hive ([Microsoft.Win32.Registry]::CurrentUser) -Key $FolderKey -Name '*'
  $envValue = @(
    [Environment]::GetEnvironmentVariable($EnvName, 'User')
    [Environment]::GetEnvironmentVariable($EnvName, 'Machine')
  ) | Where-Object { $_ } | Select-Object -First 1
  $exe = if ($policy) { Join-Path $policy 'msedgewebview2.exe' }
  $version = if ($exe -and (Test-Path -LiteralPath $exe)) { (Get-Item -LiteralPath $exe).VersionInfo.ProductVersion } else { 'missing' }
  $evergreen = Get-EvergreenVersion
  $ecs = Get-RegistryValue -Hive ([Microsoft.Win32.Registry]::LocalMachine) -Key $PolicyRoot -Name $EcsValue

  $lines = @(
    "Machine policy BrowserExecutableFolder '*': $(if ($policy) { "$policy (version $version)" } else { 'not set' })"
    "Per-user policy (overrides it for you):    $(if ($userPolicy) { $userPolicy } else { 'not set' })"
    "${EnvName}: $(if ($envValue) { $envValue } else { 'not set' })"
    "Evergreen runtime (MicrosoftEdgeUpdate):   $(if ($evergreen) { $evergreen } else { 'not installed' })"
    "Experimentation and Configuration Service: $(if ($null -ne $ecs) { "policy $ecs (0 = off)" } else { 'default' })"
  )
  $lines | ForEach-Object { ConvertTo-Message info $_ }
}

# One handler per action, instead of a chain of if/else.
$Handlers = @{
  Check      = { Invoke-Check }
  Debloat    = { Invoke-Debloat }
  Register   = { Invoke-Register }
  Unregister = { Invoke-Unregister }
  Status     = { Invoke-Status }
}

& $Handlers[$Action]
