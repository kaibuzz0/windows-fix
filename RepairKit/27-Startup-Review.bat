@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Reading Startup information. No startup settings will be changed.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $dir=Join-Path $env:LOCALAPPDATA 'WindowsFix'; [void][IO.Directory]::CreateDirectory($dir); $entries=@(Get-CimInstance Win32_StartupCommand | Sort-Object Name); $procs=Get-Process; $summary=foreach ($item in $entries) {$label=$item.Name; $group='Unknown - verify publisher'; if ($label -match 'audio|realtek|synaptics|touchpad|security|defender|coolSense|hotkey|radeon|^AMD|^HP|intel|antivirus|vpn|backup') {$group='Keep for review'} elseif ($label -match 'OneDrive|Dropbox|Google.?Drive|iCloud') {$group='Sync - check backups'} elseif ($label -match '^(Discord|Steam|Spotify|EpicGamesLauncher|Microsoft Teams|Teams|Skype|Zoom)$') {$group='Optional if unused'}; $exe=''; if ($item.Command -match '^\s*[\x22]?([^\x22]+?\.exe)(?:[\x22\s]|$)') {try {$exe=[IO.Path]::GetFileNameWithoutExtension($Matches[1])} catch {$exe=''}}; $mb='-'; if ($exe -and $exe -notin 'cmd','powershell','rundll32','wscript','explorer','update','svchost') {$running=@($procs | Where-Object ProcessName -eq $exe); if ($running.Count) {$mb=[math]::Round(($running | Measure-Object WorkingSet64 -Sum).Sum/1MB)}}; [pscustomobject]@{Name=$label;Review=$group;LiveMB=$mb}}; $report=@('WINDOWS FIX / Startup review'; 'Names are hints only. Check publisher and enabled status in Task Manager.'; 'LiveMB = current working set of same-name processes. A dash means no usable match.'; 'This is not startup impact or guaranteed savings. Entries may already be disabled.'; 'Use Review startup apps to try disabling one optional launcher. Enable it again to undo.'; 'Keep sync running if you depend on automatic backups.'; ''); if ($entries.Count) {$report+=($summary | Format-Table -Wrap -AutoSize | Out-String -Width 110)} else {$report+='No visible startup registrations. Check Task Manager.'}; $report; $file=Join-Path $dir ('Startup-'+(Get-Date -Format 'yyyyMMdd-HHmmss')+'.txt'); $report | Set-Content -LiteralPath $file -Encoding Unicode -NoClobber; Write-Host 'Saved' $file; Start-Process notepad.exe -ArgumentList ([string][char]34+$file+[char]34)"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
