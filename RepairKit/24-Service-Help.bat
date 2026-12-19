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
echo Choose the feature that is giving you trouble. No changes until confirmation.
echo 1 Windows Update
echo 2 Wi-Fi
echo 3 Sound
echo 4 Printing
echo 5 Bluetooth
choice.exe /C 12345X /N /M "Select 1-5, or X to exit: "
set "WFchoice=%errorlevel%"
if "%WFchoice%"=="6" exit /b 0
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $groups=@('wuauserv,BITS','WlanSvc','Audiosrv,AudioEndpointBuilder','Spooler','bthserv'); $tips=@('Use Windows Update troubleshooter in Get Help if available. A stopped on-demand service can be normal. No update cache is deleted.','Check airplane mode and the Wi-Fi switch first. Restarting disconnects Wi-Fi. Never use during a remote session.','Check mute and output device first. Close calls and players. Audio may cut out.','Finish active printing first. No queued documents will be deleted by this tool.','Check pairing and radio settings first. Bluetooth devices may disconnect. Have a wired input device ready.'); $tests=@('Try Check for updates and note any error code.','Reconnect to Wi-Fi and open a website.','Test playback on the selected output.','Print one test page.','Reconnect a known paired device.'); $i=[int]$env:WFchoice-1; if ($i -lt 0 -or $i -gt 4) {exit 1}; $names=$groups[$i].Split(','); Write-Host $tips[$i]; function Inspect($key) {Get-CimInstance Win32_Service -Filter ('Name='+[char]39+$key+[char]39)}; $options=@(); foreach ($key in $names) {$s=Inspect $key; if (!$s) {Write-Host $key 'is missing. Check drivers or Windows components.'; continue}; $options+=$key; Write-Host $options.Count $s.DisplayName '-' $s.State '-' $s.StartMode; $deps=(Get-Service -Name $key).ServicesDependedOn; foreach ($dep in $deps) {Write-Host '   Requires' $dep.Name $dep.Status}}; if (!$options.Count) {exit 0}; $pick=Read-Host 'Enter a listed number to review one service, or press Enter to leave unchanged'; if ($pick -notmatch '^[12]$' -or [int]$pick -gt $options.Count) {exit 0}; $name=$options[([int]$pick-1)]; $before=Inspect $name; $service=Get-Service -Name $name; if ($before.StartMode -eq 'Disabled') {Write-Host $name 'is disabled. Only proceed if you disabled it yourself on your personal PC. Manual allows demand start. To undo, select Disabled in services.msc.'; if ((Read-Host 'Type ENABLE to change only this service to Manual, or Enter to cancel') -cne 'ENABLE') {exit 0}; $root='HKLM:\SOFTWARE\WindowsFix\ServiceUndo'; $build=(Get-CimInstance Win32_OperatingSystem).BuildNumber; if (!$build) {throw 'Cannot identify Windows build'}; function ReadMode($key) {Get-CimInstance Win32_Service -Filter ('Name='+[char]39+$key+[char]39)}; if (!(Test-Path -LiteralPath $root)) {New-Item -Path $root -Force | Out-Null}; $record='Disabled|Manual|'+$build+'|'+[datetime]::UtcNow.ToString('s')+'Z|'+[guid]::NewGuid().ToString(); function SaveState($stage) {$value=$stage+'|'+$record; Set-ItemProperty -LiteralPath $root -Name $name -Value $value; if ((Get-ItemProperty -LiteralPath $root).$name -cne $value) {throw 'Record verification failed'}}; if ((ReadMode $name).StartMode -ne 'Disabled') {throw 'Setting changed. Recheck before proceeding.'}; SaveState 'Pending'; if ((ReadMode $name).StartMode -ne 'Disabled') {throw 'Setting changed. No repair attempted.'}; Set-Service -Name $name -StartupType Manual; if ((ReadMode $name).StartMode -ne 'Manual') {throw 'Could not verify change. Review services.msc'}; SaveState 'Applied'; Write-Host 'Manual mode verified. Use Repair > Undo service change to restore Disabled.'; exit 0}; if ($service.Status -eq 'Running') {if ($i -eq 0) {Write-Host 'Already running. Leave active updates alone and use the Update troubleshooter.'; exit 0}; if (!$service.CanStop -or @($service.DependentServices | Where-Object Status -ne 'Stopped').Count) {Write-Host 'Active dependencies or stop restrictions. No change. Save work and restart Windows normally.'; exit 0}; $verb='RESTART'} elseif ($service.Status -eq 'Stopped') {$verb='START'} else {Write-Host 'Service is busy or paused. Try later.'; exit 0}; Write-Host $name $tips[$i]; Write-Host 'Windows may start required dependencies. Startup settings will stay unchanged.'; if ((Read-Host ('Type '+$verb+' to proceed, or Enter to cancel')) -cne $verb) {exit 0}; $service.Refresh(); if ([string]$service.Status -ne $before.State) {throw 'Service state changed. Review again.'}; if ($verb -eq 'START') {Start-Service -Name $name} else {Restart-Service -Name $name}; $service.WaitForStatus('Running',[timespan]::FromSeconds(20)); $after=Inspect $name; Write-Host $name $after.State $after.StartMode; if ($after.State -ne 'Running') {throw 'Service did not stay running. Check its dependencies and event history.'}; Write-Host $tests[$i]"
if errorlevel 1 (
 echo Check the error above. If a restart failed, reopen to check the service state.
 pause
 exit /b 1
)
pause
exit /b 0
