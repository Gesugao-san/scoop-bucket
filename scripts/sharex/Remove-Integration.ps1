<#
.SYNOPSIS
  Removes the Windows integration that a Scoop copy of ShareX set up for itself: context menu entries,
  file types, browser extension hosts and the Startup and Send To shortcuts.

.DESCRIPTION
  ShareX's Application settings > Integration page (and Run ShareX when Windows starts) write entries
  under HKCU that point at the ShareX.exe it runs from (ShareX/IntegrationHelpers.cs,
  ShareX/StartupManager.cs). Started from Scoop, that is the app folder, so after 'scoop uninstall' they
  would only show errors. This removes each entry only when it points into the given app folder; the
  entries of another copy (an installed or Steam ShareX) are left alone.

  Entries handled, all under HKCU\Software:
    Classes\*\shell\ShareX, Classes\Directory\shell\ShareX                  "Upload with ShareX"
    Classes\SystemFileAssociations\image\shell\ShareXImageEditor         "Edit with ShareX"
    Classes\SystemFileAssociations\image\shell\ShareXPhotoEditor         "Edit with ShareX photo editor"
    Classes\ShareX.sxcu and Classes\.sxcu, Classes\ShareX.sxie and .sxie  custom uploader and image effect files
    Google\Chrome\NativeMessagingHosts\com.getsharex.sharex, Mozilla\NativeMessagingHosts\ShareX
  and the shortcuts 'ShareX.lnk' in the user's Startup and SendTo folders.

.PARAMETER AppRoot
  The app's folder under Scoop: the parent of $dir in a hook (%USERPROFILE%\scoop\apps\ShareX).

.OUTPUTS
  System.String messages for the caller to show with Scoop's 'info'. No output means nothing was found.

.EXAMPLE
  & .\scripts\sharex\Remove-Integration.ps1 -AppRoot (Split-Path $dir) | ForEach-Object { info $_ }
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [string] $AppRoot
)

Set-StrictMode -Version Latest

$root = $AppRoot.TrimEnd('\')

<#
.SYNOPSIS
  Tells whether a registry value or shortcut target points into the app folder.
#>
function Test-OwnPath([string] $value) {
  if ([string]::IsNullOrEmpty($value)) { return $false }
  return $value.Replace('/', '\').IndexOf("$root\", [StringComparison]::OrdinalIgnoreCase) -ge 0
}

<#
.SYNOPSIS
  Returns the default value of a registry key, or $null if the key or the value is missing.
#>
function Get-DefaultValue([string] $key) {
  $item = Get-Item -LiteralPath $key -ErrorAction SilentlyContinue
  if (-not $item) { return $null }
  return $item.GetValue('')
}

# Keys whose 'command' subkey (or own default value) runs or names this copy.
$keys = [ordered]@{
  'Classes\*\shell\ShareX'                                  = 'command'
  'Classes\Directory\shell\ShareX'                          = 'command'
  'Classes\SystemFileAssociations\image\shell\ShareXImageEditor' = 'command'
  'Classes\SystemFileAssociations\image\shell\ShareXPhotoEditor' = 'command'
  'Classes\ShareX.sxcu'                                     = 'shell\open\command'
  'Classes\ShareX.sxie'                                     = 'shell\open\command'
  'Google\Chrome\NativeMessagingHosts\com.getsharex.sharex' = ''
  'Mozilla\NativeMessagingHosts\ShareX'                     = ''
}

foreach ($entry in $keys.GetEnumerator()) {
  # LiteralPath: '*' in Classes\*\shell is a real key name, not a wildcard.
  $key = "HKCU:\Software\$($entry.Key)"
  $valueKey = if ($entry.Value) { "$key\$($entry.Value)" } else { $key }
  if (-not (Test-OwnPath (Get-DefaultValue $valueKey))) { continue }
  Remove-Item -LiteralPath $key -Recurse -Force
  "Removed HKCU\Software\$($entry.Key), which pointed to this copy of ShareX."
}

# The extension keys name the file types removed above; ShareX deletes them together.
foreach ($type in 'sxcu', 'sxie') {
  $extension = "HKCU:\Software\Classes\.$type"
  if ((Get-DefaultValue $extension) -eq "ShareX.$type" -and -not (Test-Path -LiteralPath "HKCU:\Software\Classes\ShareX.$type")) {
    Remove-Item -LiteralPath $extension -Recurse -Force
    "Removed the .$type file type of this copy of ShareX."
  }
}

$shell = New-Object -ComObject WScript.Shell
foreach ($folder in 'Startup', 'SendTo') {
  $shortcut = Join-Path ([Environment]::GetFolderPath($folder)) 'ShareX.lnk'
  if (-not (Test-Path -LiteralPath $shortcut -PathType Leaf)) { continue }
  if (-not (Test-OwnPath $shell.CreateShortcut($shortcut).TargetPath)) { continue }
  Remove-Item -LiteralPath $shortcut -Force
  "Removed the $folder shortcut of this copy of ShareX."
}
