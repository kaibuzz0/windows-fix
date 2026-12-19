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
echo If compromised, remain offline. Scanning may quarantine files.
echo A clean scan cannot certify that the computer is safe.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; if (!(Get-Command Get-MpComputerStatus -ErrorAction SilentlyContinue) -or !(Get-Command Start-MpScan -ErrorAction SilentlyContinue)) {throw 'Defender commands unavailable. Open your installed antivirus and choose Full scan.'}; $state=Get-MpComputerStatus; $state | Format-List AntivirusEnabled,RealTimeProtectionEnabled,AntivirusSignatureLastUpdated,FullScanEndTime; if (!$state.AntivirusEnabled) {throw 'Defender antivirus is inactive. Check your installed security provider.'}; if ((Read-Host 'Type SCAN for a full scan with installed definitions, or Enter to exit') -cne 'SCAN') {exit 0}; Start-MpScan -ScanType FullScan; Write-Host 'Check antivirus history and the latest scan time for results.'; Get-MpComputerStatus | Format-List FullScanEndTime,AntivirusSignatureLastUpdated"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
