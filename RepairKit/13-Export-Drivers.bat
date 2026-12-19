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
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; if ([int](Get-CimInstance Win32_OperatingSystem).BuildNumber -lt 14393) {throw 'Requires Windows 10 version 1607 or later. Keep original HP installers instead.'}; $d=Read-Host 'Letter only of your trusted external backup drive (example E)'; if ($d -notmatch '^[a-zA-Z]$' -or ($d+':') -eq $env:SystemDrive) {throw 'Choose a separate drive'}; $root=$d+':\WindowsFix'; if (!(Test-Path ($d+':\'))) {throw 'Drive unavailable'}; $dest=Join-Path $root ('Drivers-'+(Get-Date -Format 'yyyyMMdd-HHmmss')); New-Item -ItemType Directory -Path $dest | Out-Null; Write-Host 'Exporting third-party packages to' $dest; pnputil.exe /export-driver '*' $dest; if ($LASTEXITCODE) {throw 'Incomplete export. Do not rely on this folder.'}; $count=@(Get-ChildItem -LiteralPath $dest -Filter '*.inf' -Recurse).Count; if (!$count) {throw 'No INF files found'}; Write-Host 'Export finished. INF files:' $count; Write-Host 'Does not include standalone HP applications. Check OS compatibility before reuse.'"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
