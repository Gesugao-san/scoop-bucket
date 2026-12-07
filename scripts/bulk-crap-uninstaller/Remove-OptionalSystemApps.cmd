@ECHO OFF
:: Remove-OptionalSystemApps.cmd
::
:: Removes optional Windows system apps that nothing else depends on, through
:: BCU-console from gesu/Bulk-Crap-Uninstaller and the uninstall list
:: optional-system-apps.bcul next to this script:
::   Xbox Game UI, Take a Test, Windows Barcode Preview, Eye Control,
::   Narrator QuickStart, Microsoft Family Safety, Assigned Access Lock app.
::
:: Usage (from an elevated prompt):
::   Remove-OptionalSystemApps.cmd        - asks before each step
::   Remove-OptionalSystemApps.cmd /N     - dry run, removes nothing
::   Remove-OptionalSystemApps.cmd /U     - unattended, asks nothing
:: Any other BCU-console switch (/V, /J=<Level>) is passed through as is.
::
:: Notes:
::   - Windows may refuse to remove some system packages (0x80073CFA);
::     BCU reports that and goes on with the rest.
::   - A cumulative update can bring the packages back; run the script again.
::   - Make a restore point first.
SETLOCAL

:: Guard: BCU-console must be installed
WHERE BCU-console >NUL 2>&1
IF ERRORLEVEL 1 (
  ECHO BCU-console not found. Install it with: scoop install gesu/Bulk-Crap-Uninstaller
  EXIT /B 1
)

:: Guard: removing system packages needs administrator rights
NET SESSION >NUL 2>&1
IF ERRORLEVEL 1 (
  ECHO Run this script from an elevated prompt ^(Run as administrator^).
  EXIT /B 1
)

SET "LIST=%~dp0optional-system-apps.bcul"
IF NOT EXIST "%LIST%" (
  ECHO Uninstall list not found: %LIST%
  EXIT /B 1
)

:: /Q - use quiet uninstallers (StoreAppHelper needs no window)
CALL BCU-console uninstall "%LIST%" /Q %*
EXIT /B %ERRORLEVEL%

