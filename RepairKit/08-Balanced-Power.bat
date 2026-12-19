@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $file=Join-Path $env:LOCALAPPDATA 'WindowsFix-PreviousPlan.txt'; $balanced='381b4222-f694-41f0-9685-ff5bb260df2e'; function CurrentPlan { $line=powercfg.exe /getactivescheme; if ($LASTEXITCODE -ne 0 -or $line -notmatch '[0-9a-fA-F-]{36}') {throw 'Cannot identify plan'}; return ([guid]$Matches[0]).ToString() }; $old=CurrentPlan; powercfg.exe /list; $action=Read-Host 'B for Balanced, U to undo, Enter to cancel'; if ($action -eq 'B') {if ($old -eq $balanced) {Write-Host 'Already Balanced'; exit 0}; if (Test-Path $file) {throw 'Undo the previous switch first'}; $target=$balanced; Set-Content -LiteralPath $file -Value $old -NoClobber -Encoding ASCII} elseif ($action -eq 'U') {$target=([guid](Get-Content -LiteralPath $file -Raw).Trim()).ToString(); if ($old -ne $balanced -and $old -ne $target) {throw 'Plan changed elsewhere. Review manually.'}} else {exit 0}; powercfg.exe /setactive $target; if ($LASTEXITCODE -ne 0 -or (CurrentPlan) -ne $target) {throw 'Switch failed. Previous plan saved. Use U to retry recovery.'}; if ($action -eq 'U') {Remove-Item -LiteralPath $file}; powercfg.exe /getactivescheme"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
