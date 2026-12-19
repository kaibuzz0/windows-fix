@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
powershell.exe -NoProfile -Command "$os=Get-CimInstance Win32_OperatingSystem; if ($os.ProductType -ne 1 -or [int]$os.BuildNumber -lt 22000) {exit 1}"
if errorlevel 1 (
 echo Could not verify Windows 11 desktop. No settings opened.
 pause
 exit /b 1
)
echo Look for Fix problems using Windows Update, then Reinstall now if available.
echo Avoid Reset PC if you want to keep installed apps. This only opens Settings.
pause
start "" "ms-settings:recovery"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Operation needs attention. Photograph the error above before closing.
pause
exit /b 1
