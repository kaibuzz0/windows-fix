@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Test a copy of your current plan capped at 85 percent maximum CPU state.
echo May reduce heat and peak speed. Does not control the fan or guarantee lower heat.
echo Use the same Windows account for undo. Do not combine with tool 08.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $file=Join-Path $env:LOCALAPPDATA 'WindowsFix-Quiet.txt'; function Plan { $s=powercfg.exe /getactivescheme; if ($LASTEXITCODE -or $s -notmatch '[a-f0-9-]{36}') {throw 'Cannot read plan'}; ([guid]$Matches[0]).ToString() }; function RunPower {powercfg.exe @args; if ($LASTEXITCODE) {throw 'Power change failed. Review powercfg /list and the saved plan IDs.'}}; $old=Plan; $a=Read-Host 'T to test, U to restore previous plan, Enter to exit'; if ($a -eq 'T') {if (Test-Path $file) {throw 'Undo earlier test first'}; $id=[guid]::NewGuid().ToString(); Write-Host 'Original' $old 'Test' $id; RunPower /duplicatescheme $old $id; try {RunPower /changename $id 'Windows Fix Quiet Test'; RunPower /setacvalueindex $id SUB_PROCESSOR PROCTHROTTLEMAX 85; RunPower /setdcvalueindex $id SUB_PROCESSOR PROCTHROTTLEMAX 85; Set-Content -LiteralPath $file -Value @($old,$id) -Encoding ASCII -NoClobber} catch {powercfg.exe /delete $id; throw}; RunPower /setactive $id; if ((Plan) -ne $id) {throw 'Check active plan and use U'}; Write-Host 'Test plan active. Use U after comparison.'} elseif ($a -eq 'U') {$saved=@(Get-Content -LiteralPath $file); $original=([guid]$saved[0]).ToString(); $test=([guid]$saved[1]).ToString(); if ($old -notin $original,$test) {throw 'Another plan is active. Select the original or test plan first.'}; RunPower /setactive $original; if ((Plan) -ne $original) {throw 'Cannot verify restoration'}; Write-Host 'Original active. The inactive test copy can be removed in Power Options.'; Remove-Item -LiteralPath $file}"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
