@ECHO OFF
:: Export-InstalledApps-Legacy.cmd: writes the list of installed programs to a CSV file on the desktop.
:: For Windows XP to 11; runs Export-InstalledApps-Legacy.vbs next to it with cscript. Pass /all to also
:: list system components and updates. Part of the gesu Scoop bucket (docs/export-apps.md).
SETLOCAL
:: On 64-bit Windows a 32-bit console would start the 32-bit cscript; Sysnative reaches the 64-bit one.
SET "CSCRIPT=%SystemRoot%\System32\cscript.exe"
IF EXIST "%SystemRoot%\Sysnative\cscript.exe" SET "CSCRIPT=%SystemRoot%\Sysnative\cscript.exe"
"%CSCRIPT%" //NOLOGO "%~dp0Export-InstalledApps-Legacy.vbs" %*
ECHO.
PAUSE
ENDLOCAL

