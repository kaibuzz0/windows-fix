@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
set "kitroot=%~dp0"
echo Checking local menu links and PowerShell syntax. No repair commands will run.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $menu=Get-Content -LiteralPath (Join-Path $env:kitroot 'START-HERE.bat'); $tasks=@($menu | Where-Object {$_ -match 'set .task=.+[.]bat'}); if ($tasks.Count -ne 31) {throw 'Expected 31 menu entries'}; $n=0; $blocks=0; foreach ($task in $tasks) {$n++; $name=($task -split 'task=')[-1].Trim([char]34); if (!$name.StartsWith(('{0:00}-' -f $n)) -or !$task.Contains(([string][char]34+$n+[char]34))) {throw ('Incorrect mapping '+$name)}; $path=Join-Path $env:kitroot $name; $content=Get-Content -LiteralPath $path; foreach ($line in $content) {if ($line.Length -gt 8191) {throw ('Line too long '+$name)}; if ($line -like 'powershell.exe *-Command *') {$source=($line -split '-Command ',2)[1].Trim([char]34); $tokens=$null; $issues=$null; [void][Management.Automation.Language.Parser]::ParseInput($source,[ref]$tokens,[ref]$issues); if ($issues.Count) {throw ($name+' '+($issues.Message -join ', '))}; $blocks++}}; Write-Host 'Checked' $name}; $links=@(Get-Content -LiteralPath (Join-Path $env:kitroot '20-Dashboard.bat') | Where-Object {$_ -like 'set *WFTask*'}); if ($links.Count -ne 32) {throw 'Incomplete dashboard'}; $index=0; $titles=@{}; foreach ($link in $links) {$index++; $parts=$link.TrimEnd([char]34) -split '[|]'; if ($parts.Count -ne 4 -or $parts[0] -notmatch ('WFTask'+$index+'=[0-3]$') -or $titles.ContainsKey($parts[1])) {throw 'Bad dashboard entry'}; $titles[$parts[1]]=1; $number=[int]$parts[2].Substring(0,2); if ($number -lt 1 -or $number -gt $tasks.Count -or !$tasks[$number-1].EndsWith(($parts[2]+[char]34))) {throw ('Invalid target '+$parts[2])}}; Write-Host 'Dashboard links checked:' $index; Write-Host 'Menu targets:' $n 'Parsed PowerShell lines:' $blocks; Write-Host 'Syntax checks only. Hardware and repair results require separate testing.'"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
