@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo HP ENVY Sleekbook - local hardware check
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $pc=Get-CimInstance Win32_ComputerSystem; $sku=(Get-ItemProperty 'HKLM:\HARDWARE\DESCRIPTION\System\BIOS').SystemSKU; $pc | Format-List Manufacturer,Model; Write-Host 'Product number:' $sku; Get-CimInstance Win32_OperatingSystem | Format-List Caption,BuildNumber,OSArchitecture; Get-CimInstance Win32_Processor | Format-List Name; Get-CimInstance Win32_BIOS | Format-List SMBIOSBIOSVersion; if ($sku -notmatch '^E0L06UA(#ABA)?$') {Write-Warning 'Expected E0L06UA not confirmed. Check label before selecting drivers.'} else {Write-Host 'Product matches HP ENVY m6-k022dx'}; $bad=@(Get-CimInstance Win32_PnPEntity | Where-Object {$null -ne $_.ConfigManagerErrorCode -and $_.ConfigManagerErrorCode -ne 0}); Write-Host 'Device problem codes reported:' $bad.Count; $bad | Format-Table Name,ConfigManagerErrorCode -Wrap; Get-CimInstance Win32_PnPSignedDriver | Where-Object {$_.DeviceClass -in 'DISPLAY','MEDIA','NET','BLUETOOTH'} | Format-Table DeviceName,DriverVersion -Wrap"
if errorlevel 1 (
 echo Check incomplete. Keep the error message for troubleshooting.
 pause
 exit /b 1
)
echo No drivers changed. Share only the product number, Windows build and device errors.
pause
