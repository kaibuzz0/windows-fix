@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Use only while physically at your own computer.
echo Clear Allow Remote Assistance connections if you do not use it.
echo Under Remote Desktop choose Don't allow connections if available. Click Apply.
echo Some editions do not offer Remote Desktop hosting.
echo Separate remote support apps are not controlled by these settings.
choice.exe /C YN /M "Open Remote settings"
if not "%errorlevel%"=="1" exit /b 0
if not exist "%SystemRoot%\System32\SystemPropertiesRemote.exe" goto failed
start "" "%SystemRoot%\System32\SystemPropertiesRemote.exe"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
