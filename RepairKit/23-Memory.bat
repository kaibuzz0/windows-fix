@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Reading hardware information. Missing sensors may be normal.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $report=@('WINDOWS FIX / Memory'; (Get-Date).ToString('g')); try {$ram=@(Get-CimInstance Win32_PhysicalMemory); if (!$ram.Count) {throw 'none'}; foreach ($bank in $ram) {$report+=('Reported module: '+[math]::Round($bank.Capacity/1GB,2)+' GB')}} catch {$report+='Module inventory unavailable'}; try {$os=Get-CimInstance Win32_OperatingSystem; $report+=('Usable GB: '+[math]::Round($os.TotalVisibleMemorySize/1MB,2)); $report+=('Available GB now: '+[math]::Round($os.FreePhysicalMemory/1MB,2))} catch {$report+='Live memory figures unavailable'}; $report+='Low available memory alone does not mean RAM is faulty.'; $report+=''; $report+='Most recent Windows Memory Diagnostic result - verify the date:'; try {$event=Get-WinEvent -FilterHashtable @{LogName='System';ProviderName='Microsoft-Windows-MemoryDiagnostics-Results'} -MaxEvents 1; $report+=$event.TimeCreated.ToString('g'); if ($event.Message) {$report+=$event.Message} else {$report+='Result text unavailable. Check Event Viewer.'}} catch {$report+='No readable result. This does not indicate a pass.'}; $report+='If errors are reported, back up files and seek hardware service before upgrading.'; $report; $dir=Join-Path $env:LOCALAPPDATA 'WindowsFix'; [void][IO.Directory]::CreateDirectory($dir); $file=Join-Path $dir ('Memory-'+(Get-Date -Format 'yyyyMMdd-HHmmss')+'.txt'); $report | Set-Content -LiteralPath $file -Encoding Unicode -NoClobber; Write-Host 'Saved' $file; Start-Process notepad.exe -ArgumentList ([string][char]34+$file+[char]34)"
if errorlevel 1 goto failed
echo Save your work before testing. Windows will offer restart options.
echo After the test, run this tool again and check the result date.
choice.exe /C NY /N /M "Open Windows Memory Diagnostic? N to exit, Y to open: "
if not "%errorlevel%"=="2" exit /b 0
if not exist "%SystemRoot%\System32\mdsched.exe" goto failed
start "" "%SystemRoot%\System32\mdsched.exe"
if errorlevel 1 goto failed
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
