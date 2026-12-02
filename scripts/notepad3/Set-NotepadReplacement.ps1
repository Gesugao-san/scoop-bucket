<#
.SYNOPSIS
  Makes every start of Windows Notepad open Notepad3 from Scoop instead, or undoes that.

.DESCRIPTION
  Uses the Image File Execution Options (IFEO) method that Notepad3 inherited from Notepad2-mod and that
  upstream's installer offers: a 'Debugger' value under IFEO\notepad.exe makes Windows start
  '"<Notepad3.exe>" /z <path of notepad.exe> <arguments>' whenever notepad.exe is started, and /z makes
  Notepad3 skip the notepad.exe path. This covers Explorer's "Edit" verb, programs that call notepad.exe and
  the 'notepad' command.

  Windows 11 ships IFEO\notepad.exe with UseFilter=1 and filter subkeys that send notepad.exe to the Store
  Notepad; with the filter on, a 'Debugger' value at the top of the key is ignored. -Enable therefore sets
  UseFilter to 0 and keeps the old value in 'Notepad3.Scoop.UseFilter' (the string 'absent' when there was
  none), so that -Disable can put it back. The filter subkeys are not touched.

  HKLM needs an elevated shell. Only the 64-bit registry view is changed, whatever PowerShell runs this.

  The manifest copies this script into the app folder; 'scoop uninstall Notepad3' runs it with -Disable,
  which only removes a replacement that points into this app.

.PARAMETER Enable
  Replace Notepad with Notepad3.

.PARAMETER Disable
  Undo the replacement, if it points at this Notepad3.

.PARAMETER Path
  Notepad3.exe to start. Defaults to Notepad3.exe next to this script, through the app's 'current' folder
  when the script was started from a version folder, so the entry survives 'scoop update'.

.PARAMETER Force
  With -Enable: replace an existing replacement that points somewhere else (another editor, or a Notepad3
  installed with upstream's installer).

.PARAMETER Quiet
  With -Disable: say nothing when there is nothing to undo ('scoop uninstall' uses this).

.OUTPUTS
  Messages only. Exit code 0 when the replacement is in the requested state, 1 otherwise. The user's
  profile folder is shown as %USERPROFILE%.

.EXAMPLE
  # From an elevated shell:
  & "$env:USERPROFILE\scoop\apps\Notepad3\current\Set-NotepadReplacement.ps1" -Enable

.EXAMPLE
  & "$env:USERPROFILE\scoop\apps\Notepad3\current\Set-NotepadReplacement.ps1" -Disable
#>
[CmdletBinding(DefaultParameterSetName = 'Enable')]
param(
  [Parameter(Mandatory, ParameterSetName = 'Enable')]
  [switch] $Enable,

  [Parameter(Mandatory, ParameterSetName = 'Disable')]
  [switch] $Disable,

  [string] $Path = (Join-Path $PSScriptRoot 'Notepad3.exe'),

  [Parameter(ParameterSetName = 'Enable')]
  [switch] $Force,

  [Parameter(ParameterSetName = 'Disable')]
  [switch] $Quiet
)

$ifeoPath = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\notepad.exe'
$backupName = 'Notepad3.Scoop.UseFilter'

<#
.SYNOPSIS
  Hides the user's profile folder in text that is shown to the user.
#>
function Get-ShownText([string] $Text) {
  if (-not $env:USERPROFILE) { return $Text }
  $Text -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%'
}

<#
.SYNOPSIS
  Tells whether the current process runs elevated.
#>
function Test-Elevated {
  $principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
  $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

<#
.SYNOPSIS
  Turns ...\apps\Notepad3\<version>\Notepad3.exe into ...\apps\Notepad3\current\Notepad3.exe when that exists.
#>
function Get-CurrentPath([string] $ExePath) {
  $versionDir = Split-Path $ExePath
  if ((Split-Path $versionDir -Leaf) -eq 'current') { return $ExePath }
  $current = Join-Path (Split-Path $versionDir) 'current'
  $candidate = Join-Path $current (Split-Path $ExePath -Leaf)
  if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
  $ExePath
}

<#
.SYNOPSIS
  Opens IFEO\notepad.exe in HKLM's 64-bit view; $null when it does not exist and -Create is not given.
.PARAMETER Create
  Create the key if it is missing (opens it writable).
.PARAMETER Writable
  Open an existing key for writing (needs an elevated shell).
#>
function Open-IfeoKey([switch] $Create, [switch] $Writable) {
  $hklm = [Microsoft.Win32.RegistryKey]::OpenBaseKey('LocalMachine', 'Registry64')
  if ($Create) { return $hklm.CreateSubKey($ifeoPath) }
  $hklm.OpenSubKey($ifeoPath, [bool]$Writable)
}

<#
.SYNOPSIS
  Tells whether a Debugger value starts a program from this app's folder.
#>
function Test-IsOurs([string] $Debugger) {
  $Debugger -and $Debugger.IndexOf($appRoot, [StringComparison]::OrdinalIgnoreCase) -ge 0
}

$Path = Get-CurrentPath ([IO.Path]::GetFullPath($Path))
# The app's own folder (...\apps\Notepad3): a Debugger inside it is this package's, whatever version folder it names.
$appRoot = (Split-Path (Split-Path $Path)).TrimEnd('\') + '\'
$regCommand = "reg delete `"HKLM\$ifeoPath`" /v Debugger /f"

if ($Enable) {
  if (-not (Test-Elevated)) {
    Write-Warning "Replacing Notepad needs an elevated shell (it writes to HKLM). Run the same command from 'Run as administrator'."
    exit 1
  }
  if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    Write-Warning "Notepad3 not found at '$(Get-ShownText $Path)'."
    exit 1
  }

  $key = Open-IfeoKey -Create
  try {
    $debugger = [string]$key.GetValue('Debugger', '')
    if ($debugger -and -not (Test-IsOurs $debugger) -and -not $Force) {
      Write-Warning "Notepad is already replaced by: $(Get-ShownText $debugger). Add -Force to replace it with this Notepad3."
      exit 1
    }

    # Keep the filter's original state once, so that -Disable restores what Windows had, not our own 0.
    if ($null -eq $key.GetValue($backupName)) {
      $useFilter = $key.GetValue('UseFilter')
      if ($null -eq $useFilter) {
        $key.SetValue($backupName, 'absent', 'String')
      } else {
        $key.SetValue($backupName, [int]$useFilter, 'DWord')
      }
    }
    if ($null -ne $key.GetValue('UseFilter')) { $key.SetValue('UseFilter', 0, 'DWord') }

    $key.SetValue('Debugger', "`"$Path`" /z", 'String')
  } finally {
    $key.Dispose()
  }

  Write-Host "Notepad is now replaced by $(Get-ShownText $Path)."
  if ($Path.StartsWith("$env:USERPROFILE\", [StringComparison]::OrdinalIgnoreCase)) {
    Write-Warning 'Notepad3 is in your user profile: other Windows accounts cannot start it and get an error instead of Notepad. Install it globally (scoop install -g) if others use this computer.'
  }
  exit 0
}

# -Disable: read first, so that nothing to undo needs no elevation.
$key = Open-IfeoKey
$debugger = if ($key) { [string]$key.GetValue('Debugger', '') } else { '' }
$backup = if ($key) { $key.GetValue($backupName) } else { $null }
if ($key) { $key.Dispose() }

if (-not $debugger) {
  if (-not $Quiet) { Write-Host 'Notepad is not replaced.' }
  exit 0
}
if (-not (Test-IsOurs $debugger)) {
  if (-not $Quiet) { Write-Host "Notepad is replaced by another program, left as is: $(Get-ShownText $debugger)." }
  exit 0
}

if (-not (Test-Elevated)) {
  $restore = switch ("$backup") {
    '' { '' }
    'absent' { " and reg delete `"HKLM\$ifeoPath`" /v UseFilter /f" }
    default { " and reg add `"HKLM\$ifeoPath`" /v UseFilter /t REG_DWORD /d $backup /f" }
  }
  if ("$backup") { $restore += " and reg delete `"HKLM\$ifeoPath`" /v $backupName /f" }
  Write-Warning "Notepad is still replaced by $(Get-ShownText $debugger), which will not start once Notepad3 is removed. Undoing it needs an elevated shell; run there: $regCommand$restore"
  exit 1
}

$key = Open-IfeoKey -Writable
try {
  $key.DeleteValue('Debugger')
  if ($null -ne $backup) {
    if ("$backup" -eq 'absent') {
      $key.DeleteValue('UseFilter', $false)
    } else {
      $key.SetValue('UseFilter', [int]$backup, 'DWord')
    }
    $key.DeleteValue($backupName)
  }
} finally {
  $key.Dispose()
}

Write-Host "Notepad is no longer replaced by $(Get-ShownText $debugger)."
exit 0
