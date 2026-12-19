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
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $list=@('Spooler','BITS','wuauserv','XblAuthManager','XblGameSave','XboxNetApiSvc','XboxGipSvc'); Get-CimInstance Win32_Service | Where-Object {$_.StartMode -eq 'Disabled'} | Sort-Object Name | Format-Table Name,DisplayName -Wrap; Write-Host 'Available recovery choices'; Get-CimInstance Win32_Service | Where-Object {$_.Name -in $list} | Format-Table Name,StartMode,State; $name=Read-Host 'Type one listed name YOU disabled to allow manual start, or Enter to exit'; if (!$name) {exit 0}; if ($name -notin $list) {throw 'Outside recovery list'}; $s=Get-CimInstance Win32_Service | Where-Object Name -eq $name; if ($s.StartMode -ne 'Disabled') {throw 'Missing or already enabled. No change.'}; Write-Host 'Previous mode Disabled. Undo in services.msc by setting' $name 'back to Disabled.'; if ((Read-Host 'Type YES to change this service to Manual. It may start on demand') -ne 'YES') {exit 0}; Set-Service -Name $name -StartupType Manual; $check=Get-CimInstance Win32_Service | Where-Object Name -eq $name; if ($check.StartMode -ne 'Manual') {throw 'Change could not be verified'}; $check | Format-Table Name,StartMode,State"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
