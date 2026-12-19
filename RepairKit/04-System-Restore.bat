@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Opens the restore wizard. Review affected programs before confirming a restore.
echo Apps, drivers and settings can roll back. Back up your files first.
choice.exe /C YN /M "Open wizard?"
if not "%errorlevel%"=="1" exit /b 1
start "" "%SystemRoot%\System32\rstrui.exe"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Operation needs attention. Photograph the error above before closing.
pause
exit /b 1
