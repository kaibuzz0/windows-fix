@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo Inventory only. Sizes are reported estimates and some apps omit them.
powershell.exe -NoProfile -Command "$roots='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'; Get-ItemProperty $roots -ErrorAction SilentlyContinue | Where-Object {$_.DisplayName -and !$_.SystemComponent} | Sort-Object {[double]$_.EstimatedSize} -Descending | Select-Object DisplayName,Publisher,@{n='MB';e={if ($_.EstimatedSize) {[math]::Round($_.EstimatedSize/1024)}}} | Format-Table -Wrap; Write-Host 'Optional app candidates for review only'; Get-AppxPackage | Where-Object {!$_.IsFramework -and $_.Name -match 'Xbox|GamingApp|Solitaire|Clipchamp|BingNews|BingWeather|Spotify|CandyCrush|Teams'} | Format-Table Name,Version"
echo Remove only known unwanted apps you can reinstall. Back up app data first.
echo Keep hardware utilities, drivers, runtimes, Store and security tools.
choice.exe /C DAN /M "D desktop programs, A modern apps on Windows 10 or 11, N exit"
if "%errorlevel%"=="1" (
 start "" control.exe appwiz.cpl
) else if "%errorlevel%"=="2" (
 start "" "ms-settings:appsfeatures"
)
exit /b 0
