@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
powershell.exe -NoProfile -Command "if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {exit 1}"
if errorlevel 1 (
 echo Right-click this file and choose Run as administrator. Windows PowerShell is required.
 pause
 exit /b 1
)
if exist "%SystemRoot%\System32\winpeshl.ini" echo Use only in the installed Windows desktop.
reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\MiniNT" >nul 2>&1
if not errorlevel 1 (
 echo Start your installed Windows desktop first.
 pause
 exit /b 1
)
echo Repairs Windows components and protected files. No reset or automatic restart.
echo Back up important files first. Connect power and internet. Close other apps.
choice.exe /C YN /N /M "Start repair? [Y/N] "
if not "%errorlevel%"=="1" exit /b 1
dism.exe /Online /Cleanup-Image /RestoreHealth
set "result=%errorlevel%"
if "%result%"=="3010" goto reboot
if not "%result%"=="0" (
 echo DISM returned %result%. SFC skipped. See %SystemRoot%\Logs\DISM\dism.log
 goto failed
)
sfc.exe /scannow
echo SFC returned %errorlevel%. Read the Windows Resource Protection summary above.
echo If files remain damaged see %SystemRoot%\Logs\CBS\CBS.log and README.md.
echo Restart when ready and run 02-Check-Windows again.
pause
exit /b
:reboot
echo Restart manually and run this repair again to continue with SFC.
pause
exit /b 3010
:failed
echo Operation needs attention. Photograph the error above before closing.
pause
exit /b 1
