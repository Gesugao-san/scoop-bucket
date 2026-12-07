<#
.SYNOPSIS
  Registers or removes the logon task of the Win11-Toggle-Rounded-Corners package.

.DESCRIPTION
  The patch lives in the memory of dwm.exe and is lost whenever dwm.exe
  restarts, so the package re-applies it with a scheduled task at every
  logon of the user who installed it, the way the upstream installer does
  ("Just me"). The task runs with highest privileges, so registering it
  needs administrator rights: when the current shell has none, the script
  starts itself once more elevated (one UAC prompt) and waits.

  The task points to the package's 'current' folder, so it survives updates.

.PARAMETER Action
  Register (and run once at once) or Unregister (and bring the rounded
  corners back at once with --enable, when -Exe is given).

.PARAMETER Exe
  Path of win11-toggle-rounded-corners.exe; needed for Register.

.PARAMETER User
  Account the task runs for, DOMAIN\Name. Defaults to the current user;
  passed on explicitly to the elevated copy.

.PARAMETER Mode
  Argument for the exe: --disable (square corners) or --small.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory)] [ValidateSet('Register', 'Unregister')] [string] $Action,
  [string] $Exe,
  [string] $User = "$env:USERDOMAIN\$env:USERNAME",
  [ValidateSet('--disable', '--small')] [string] $Mode = '--disable'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$TaskName = 'gesu Win11-Toggle-Rounded-Corners'

<#
.SYNOPSIS
  True when the shell runs elevated.
#>
function Test-Admin {
  $id = [Security.Principal.WindowsIdentity]::GetCurrent()
  return ([Security.Principal.WindowsPrincipal] $id).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

<#
.SYNOPSIS
  Starts this script again elevated with the same arguments and waits.
#>
function Invoke-Elevated {
  $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"",
    '-Action', $Action, '-User', "`"$User`"", '-Mode', $Mode)
  if ($Exe) { $argList += @('-Exe', "`"$Exe`"") }
  $proc = Start-Process powershell -Verb RunAs -Wait -PassThru -WindowStyle Hidden -ArgumentList $argList
  if ($proc.ExitCode -ne 0) { throw "The elevated run failed (exit code $($proc.ExitCode))." }
}

<#
.SYNOPSIS
  Creates the logon task and runs it once, so the corners change right away.
#>
function Register-Task {
  if (-not $Exe) { throw 'Register needs -Exe.' }
  $taskAction = New-ScheduledTaskAction -Execute $Exe -Argument $Mode
  $trigger = New-ScheduledTaskTrigger -AtLogOn -User $User
  $principal = New-ScheduledTaskPrincipal -UserId $User -LogonType Interactive -RunLevel Highest
  # Task Scheduler skips tasks on battery by default.
  $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
    -StartWhenAvailable -MultipleInstances IgnoreNew
  Register-ScheduledTask -TaskName $TaskName -Action $taskAction -Trigger $trigger `
    -Principal $principal -Settings $settings -Description 'Re-applies Win11 Toggle Rounded Corners at logon (Scoop, gesu bucket)' `
    -Force | Out-Null
  Start-ScheduledTask -TaskName $TaskName
}

<#
.SYNOPSIS
  Removes the logon task if it exists and restores rounded corners.
#>
function Unregister-Task {
  $task = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
  if ($task) { Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false }
  if ($Exe -and (Test-Path $Exe)) { & $Exe --enable }
}

# Guard: not elevated - hand over to an elevated copy
if (-not (Test-Admin)) {
  Invoke-Elevated
  return
}

$handlers = @{
  Register   = { Register-Task }
  Unregister = { Unregister-Task }
}
& $handlers[$Action]
