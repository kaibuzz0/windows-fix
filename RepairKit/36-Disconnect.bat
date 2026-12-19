@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo If you suspect active access, unplug Ethernet and USB tethering now.
echo Turn off Wi-Fi and mobile broadband. Use the computer directly.
echo This button opens Network Connections. It does not disconnect automatically.
echo Right-click each active connection and choose Disable. Check all links.
echo To reconnect after recovery, return here and choose Enable.
choice.exe /C YN /M "Open Network Connections"
if not "%errorlevel%"=="1" exit /b 0
start "" control.exe ncpa.cpl
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
