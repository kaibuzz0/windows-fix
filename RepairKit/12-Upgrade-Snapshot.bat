@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Save BEFORE on a working installation. Compare AFTER on the same computer.
echo Use a private external drive. These reports are not a backup of files or Windows.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $d=Read-Host 'Letter only of your trusted external backup drive (example E)'; if ($d -notmatch '^[a-zA-Z]$' -or ($d+':') -eq $env:SystemDrive) {throw 'Choose a separate drive'}; $root=$d+':\WindowsFix'; if (!(Test-Path ($d+':\'))) {throw 'Drive unavailable'}; $mode=Read-Host 'B for new baseline, C to compare, Enter to quit'; if ($mode -notin 'B','C') {exit 0}; $ref=Join-Path $root 'Before.txt'; if ($mode -eq 'B' -and (Test-Path $ref)) {throw 'Baseline exists. Preserve or rename WindowsFix before creating another.'}; if ($mode -eq 'C' -and !(Test-Path $ref)) {throw 'Missing Before.txt'}; $rows=@(Get-CimInstance Win32_ComputerSystem | ForEach-Object {'Model | '+$_.Model}; Get-CimInstance Win32_OperatingSystem | ForEach-Object {'Windows | '+$_.Caption+' | '+$_.BuildNumber}; Get-CimInstance Win32_Service | ForEach-Object {'Service | '+$_.Name+' | '+$_.StartMode}; Get-CimInstance Win32_PnPSignedDriver | ForEach-Object {'Driver | '+$_.DeviceName+' | '+$_.DriverProviderName+' | '+$_.DriverVersion}; Get-CimInstance Win32_PnPEntity | Where-Object {$_.ConfigManagerErrorCode -gt 0} | ForEach-Object {'Device error | '+$_.Name+' | '+$_.ConfigManagerErrorCode}; Get-CimInstance Win32_StartupCommand | ForEach-Object {'Startup | '+$_.Name}; powercfg.exe /getactivescheme; if ($LASTEXITCODE) {throw 'Power plan query failed'}) | Sort-Object; if (!(Test-Path $root)) {New-Item -ItemType Directory -Path $root | Out-Null}; if ($mode -eq 'B') {$rows | Set-Content -LiteralPath $ref -Encoding Unicode -NoClobber; Write-Host 'Saved' $ref} else {$dest=Join-Path $root (Get-Date -Format 'yyyyMMdd-HHmmss'); New-Item -ItemType Directory -Path $dest | Out-Null; $rows | Set-Content (Join-Path $dest 'After.txt') -Encoding Unicode; $diff=Compare-Object (Get-Content -LiteralPath $ref) $rows; $report=@('BEFORE ONLY and NOW ONLY show differences, not recommended changes.'; foreach ($item in $diff) {if ($item.SideIndicator -eq '=>') {'NOW ONLY | '+$item.InputObject} else {'BEFORE ONLY | '+$item.InputObject}}); $report | Set-Content (Join-Path $dest 'Changes.txt') -Encoding Unicode; Write-Host 'Reports saved in' $dest; $report | Select-Object -First 15}"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
