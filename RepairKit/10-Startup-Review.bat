@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Startup entries may include items already disabled. Check Status in Task Manager.
powershell.exe -NoProfile -Command "Get-CimInstance Win32_StartupCommand | Sort-Object Name | Format-Table Name,Location -Wrap"
echo Open Startup or Startup apps. Disable ONE optional launcher, then reboot and compare.
echo To undo, right-click the same entry and choose Enable.
echo Keep security, touchpad, HP thermal, graphics, audio and hotkey utilities.
echo Disabling OneDrive startup pauses automatic sync after sign-in until you launch it.
choice.exe /C YN /M "Open Task Manager"
if not "%errorlevel%"=="1" exit /b 0
start "" taskmgr.exe
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
