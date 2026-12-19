@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Get-CimInstance Win32_ComputerSystem | Format-List Manufacturer,Model; Get-CimInstance Win32_OperatingSystem | Format-List Caption,Version,BuildNumber,OSArchitecture"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Operation needs attention. Photograph the error above before closing.
pause
exit /b 1
