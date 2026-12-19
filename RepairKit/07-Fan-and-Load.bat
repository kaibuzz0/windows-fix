@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Close apps and let the computer settle before sampling. This takes about 15 seconds.
powercfg.exe /getactivescheme
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Get-CimInstance Win32_OperatingSystem | Select-Object Caption,BuildNumber,@{n='FreeMB';e={[int]($_.FreePhysicalMemory/1024)}} | Format-List; Get-CimInstance Win32_DiskDrive | Format-Table Model,Status; Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,@{n='FreeGB';e={[math]::Round($_.FreeSpace/1GB,1)}} | Format-Table; Write-Host 'HP and thermal services'; Get-CimInstance Win32_Service | Where-Object {$_.DisplayName -match 'CoolSense|Hewlett|^HP|Thermal'} | Format-Table Name,StartMode,State; $apps=Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue | Where-Object {$_.DisplayName -match 'CoolSense'}; if ($apps) {$apps | Format-Table DisplayName,DisplayVersion} else {Write-Host 'No CoolSense entry found in machine uninstall lists'}; $n=[Environment]::ProcessorCount; 1..3 | ForEach-Object {Start-Sleep 4; Write-Host 'Sample' $_; Get-CimInstance Win32_PerfFormattedData_PerfOS_Processor | Where-Object Name -eq '_Total' | Format-Table PercentProcessorTime; Get-CimInstance Win32_PerfFormattedData_PerfDisk_PhysicalDisk | Where-Object Name -eq '_Total' | Format-Table CurrentDiskQueueLength,DiskBytesPersec; Get-CimInstance Win32_PerfFormattedData_PerfProc_Process | Where-Object {$_.Name -notin '_Total','Idle'} | Sort-Object PercentProcessorTime -Descending | Select-Object -First 5 Name,@{n='CPUpercent';e={[math]::Round($_.PercentProcessorTime/$n,1)}} | Format-Table}"
if errorlevel 1 goto failed
echo These are workload samples, not temperature or fan RPM readings.
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
