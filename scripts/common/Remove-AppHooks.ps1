<#
.SYNOPSIS
  Removes the system entries that point into an app's folder, so that 'scoop uninstall' leaves nothing
  behind that starts deleted files.

.DESCRIPTION
  Some programs hook themselves into Windows from their own folder: Process Explorer and System Informer
  replace Task Manager and Total Registry replaces Regedit through Image File Execution Options, tools such
  as ZoomIt add themselves to autostart, and WinDirStat adds an Explorer context menu entry. After
  'scoop uninstall' those entries would point at deleted files, and a replaced Task Manager or Regedit
  would not start at all.

  Manifests call this from uninstaller.script, and only for 'scoop uninstall': entries that point at the
  app's 'current' folder stay valid across updates. Only entries whose command contains the app folder
  are touched, so an entry another program or another copy set up is left alone.

  Entries in HKCU are always removed. Entries in HKLM need an elevated shell; without one, the result
  says what is left and gives the reg delete command to run.

.PARAMETER AppRoot
  The app's folder under Scoop, e.g. %USERPROFILE%\scoop\apps\Sysinternals (the parent of $dir).

.PARAMETER ImageFileExecutionOptions
  Executables whose IFEO 'Debugger' value the app may set, e.g. 'taskmgr.exe' or 'regedit.exe'.

.PARAMETER Autostart
  Also check the Run keys (HKCU, HKLM and HKLM's 32-bit view).

.PARAMETER ShellVerb
  Explorer context menu keys under Software\Classes, e.g. 'Directory\shell\WinDirStat'; HKCU and HKLM
  are both checked, through the key's 'command' subkey.

.OUTPUTS
  PSCustomObject with Removed (bool) and Message (string), one per entry found; the user's profile folder
  is shown as %USERPROFILE%. No output means nothing pointed into the app folder.

.EXAMPLE
  & .\scripts\common\Remove-AppHooks.ps1 -AppRoot (Split-Path $dir) -ImageFileExecutionOptions taskmgr.exe -Autostart
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)]
  [string] $AppRoot,

  [string[]] $ImageFileExecutionOptions = @(),

  [switch] $Autostart,

  [string[]] $ShellVerb = @()
)

$ifeoRoot = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'
$runKeys = @(
  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
  'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run'
)
$root = $AppRoot.TrimEnd('\') + '\'

<#
.SYNOPSIS
  Tells whether a registry value names a file inside the app folder.
#>
function Test-PointsIntoApp([object] $Value) {
  if (-not $Value) { return $false }
  ([string]$Value).IndexOf($root, [StringComparison]::OrdinalIgnoreCase) -ge 0
}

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
  Turns a PowerShell registry path (HKLM:\...) into the form reg.exe takes (HKLM\...).
#>
function Get-RegPath([string] $Path) {
  $Path -replace '^(HK[A-Z_]+):', '$1'
}

<#
.SYNOPSIS
  Runs one removal and describes the outcome.
.PARAMETER Remove
  The removal; it must throw on failure.
.PARAMETER What
  What the entry did, for the messages ("Task Manager replaced by ...").
.PARAMETER RegCommand
  The reg delete command that removes it by hand.
#>
function Invoke-Removal([scriptblock] $Remove, [string] $What, [string] $RegCommand) {
  try {
    & $Remove
    [PSCustomObject]@{ Removed = $true; Message = "Removed: $What." }
  } catch {
    [PSCustomObject]@{
      Removed = $false
      Message = "Left in place: $What, which would point at removed files. From an elevated shell: $RegCommand"
    }
  }
}

foreach ($exe in $ImageFileExecutionOptions) {
  $key = "HKLM:\$ifeoRoot\$exe"
  $debugger = (Get-ItemProperty -LiteralPath $key -Name Debugger -ErrorAction SilentlyContinue).Debugger
  if (-not (Test-PointsIntoApp $debugger)) { continue }
  Invoke-Removal `
    -Remove { Remove-ItemProperty -LiteralPath $key -Name Debugger -ErrorAction Stop }.GetNewClosure() `
    -What "$exe replaced by $(Get-ShownText $debugger) (Image File Execution Options)" `
    -RegCommand "reg delete `"$(Get-RegPath $key)`" /v Debugger /f"
}

foreach ($key in $(if ($Autostart) { $runKeys } else { @() })) {
  $values = Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue
  if (-not $values) { continue }
  $entries = $values.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS(Path|ParentPath|ChildName|Drive|Provider)$' }
  foreach ($entry in $entries | Where-Object { Test-PointsIntoApp $_.Value }) {
    $name = $entry.Name
    Invoke-Removal `
      -Remove { Remove-ItemProperty -LiteralPath $key -Name $name -ErrorAction Stop }.GetNewClosure() `
      -What "autostart entry '$name' ($(Get-ShownText $entry.Value)) in $(Get-RegPath $key)" `
      -RegCommand "reg delete `"$(Get-RegPath $key)`" /v `"$name`" /f"
  }
}

foreach ($verb in $ShellVerb) {
  foreach ($hive in 'HKCU:', 'HKLM:') {
    $key = "$hive\SOFTWARE\Classes\$verb"
    $command = (Get-ItemProperty -LiteralPath "$key\command" -ErrorAction SilentlyContinue).'(default)'
    if (-not (Test-PointsIntoApp $command)) { continue }
    Invoke-Removal `
      -Remove { Remove-Item -LiteralPath $key -Recurse -Force -ErrorAction Stop }.GetNewClosure() `
      -What "Explorer context menu entry $(Get-RegPath $key)" `
      -RegCommand "reg delete `"$(Get-RegPath $key)`" /f"
  }
}
