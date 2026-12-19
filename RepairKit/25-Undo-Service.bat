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
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $root='HKLM:\SOFTWARE\WindowsFix\ServiceUndo'; $build=(Get-CimInstance Win32_OperatingSystem).BuildNumber; if (!$build) {throw 'Cannot identify Windows build'}; function ReadMode($key) {Get-CimInstance Win32_Service -Filter ('Name='+[char]39+$key+[char]39)}; $allowed=@('Spooler','BITS','wuauserv','XblAuthManager','XblGameSave','XboxNetApiSvc','XboxGipSvc','WlanSvc','Audiosrv','AudioEndpointBuilder','bthserv'); if (!(Test-Path -LiteralPath $root)) {Write-Host 'No recorded service changes on this installation.'; exit 0}; $log=Get-ItemProperty -LiteralPath $root; $choices=@(); foreach ($key in $allowed) {$value=$log.$key; if (!$value) {continue}; $v=$value.Split('|'); if ($v[0] -eq 'Undone') {continue}; if ($v.Count -ne 6 -or $v[0] -ne 'Applied' -or $v[1] -ne 'Disabled' -or $v[2] -ne 'Manual' -or $v[3] -ne $build) {Write-Host $key 'Incomplete or different build. Manual review only.'; continue}; $s=ReadMode $key; if ($s.StartMode -ne 'Manual') {Write-Host $key 'Missing or changed. Skipped.'; continue}; $choices+=$key; Write-Host $choices.Count $key $s.DisplayName $v[4] 'Manual to Disabled' $s.State}; if (!$choices.Count) {Write-Host 'No eligible changes.'; exit 0}; $pick=Read-Host 'Select one number or Enter to cancel'; if ($pick -notmatch '^[1-9][0-9]?$' -or [int]$pick -gt $choices.Count) {exit 0}; $name=$choices[([int]$pick-1)]; Write-Host 'Disabling' $name 'may break updates, networking, audio, printing or other features. No services will be stopped. Only continue if this change is still yours.'; if ((Read-Host 'Type UNDO to restore Disabled') -cne 'UNDO') {exit 0}; $expected=$log.$name; if ((Get-ItemProperty -LiteralPath $root).$name -cne $expected -or (ReadMode $name).StartMode -ne 'Manual') {throw 'Record or setting changed. Cancelled.'}; Set-Service -Name $name -StartupType Disabled; if ((ReadMode $name).StartMode -ne 'Disabled') {throw 'Could not verify restoration'}; Write-Host $name 'Disabled startup verified. Running services may continue until restart.'; Set-ItemProperty -LiteralPath $root -Name $name -Value ('Undone'+$expected.Substring(7))"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Review service startup settings in services.msc before retrying.
pause
exit /b 1
