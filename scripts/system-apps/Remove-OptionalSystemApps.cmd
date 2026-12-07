@ECHO OFF
:: Remove-OptionalSystemApps.cmd
::
:: Launcher for Remove-OptionalSystemApps.ps1 next to it, for a double click
:: or a cmd prompt. Asks for administrator rights when it has none.
:: Arguments go to the script as is:
::   Remove-OptionalSystemApps.cmd -WhatIf
::   Remove-OptionalSystemApps.cmd -Undo
SETLOCAL

SET "PS1=%~dp0Remove-OptionalSystemApps.ps1"

:: Guard: not elevated - start an elevated window and leave
NET SESSION >NUL 2>&1
IF ERRORLEVEL 1 (
  powershell -NoProfile -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoProfile -ExecutionPolicy Bypass -NoExit -File \"%PS1%\" %*'"
  EXIT /B 0
)

:: Already elevated - run in this window
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" %*

