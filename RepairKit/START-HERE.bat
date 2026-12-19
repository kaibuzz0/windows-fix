@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo WINDOWS FIX - choose one task. Reopen this menu for the next task.
echo A star means administrator rights are required. Approve only trusted scripts.
echo 1    01 PC Model
echo 2  * 02 Check Windows
echo 3  * 03 Repair Windows
echo 4    04 System Restore
echo 5    05 Windows 11 Recovery
echo 6    06 HP Envy Check
echo 7    07 Fan and Load
echo 8    08 Balanced Power
echo 9  * 09 Service Recovery
echo A    10 Startup Review
echo B    11 App Review
echo C    12 Upgrade Snapshot
echo D  * 13 Export Drivers
echo E    14 Recovery Tools
echo F    15 Quiet Profile
echo G    16 Performance Tools
echo H    17 Measure and compare performance
echo I    18 Check kit files and syntax
echo J    19 GUIDE ME - start here if unsure. No repairs.
echo K    20 Open graphical dashboard
echo N    21 Crash and update history
echo O    22 Battery, storage and cooling
echo P    23 Memory and test history
echo Q  * 24 Fix updates, Wi-Fi, sound, printing or Bluetooth
echo R  * 25 Undo service change
echo S    26 Boot history and comparison
echo T    27 Startup suggestions
echo U    28 Storage usage
echo V    29 App dependencies
echo W    30 Reduced motion and undo
echo Y    31 System health summary
echo Z    32 Service dependencies
echo M    Enter a two-digit tool number, 33 Windows Update check or 34 Connection check
echo M    Security: 35 * Inbound shield, 36 Disconnect help
echo M    Security: 37 * Defender scan, 38 Remote access settings
choice.exe /C 123456789ABCDEFGHIJKNOPQRSTUVWYZMX /N /M "Shortcut, M for number, or X to exit: "
set "pick=%errorlevel%"
if "%pick%"=="33" goto number
if %pick% GTR 32 exit /b 0
goto dispatch
:number
choice.exe /C 0123456789X /N /M "First digit or X to cancel: "
set /a "tens=%errorlevel%-1"
if %tens% LSS 0 exit /b 0
if %tens% GTR 9 exit /b 0
choice.exe /C 0123456789X /N /M "Second digit or X to cancel: "
set /a "units=%errorlevel%-1"
if %units% LSS 0 exit /b 0
if %units% GTR 9 exit /b 0
set /a "pick=tens*10+units"
if %pick% LSS 1 goto invalid
if %pick% GTR 38 goto invalid
goto dispatch
:invalid
echo Choose a number from 01 to 38.
pause
exit /b 1
:dispatch
set "task="
if "%pick%"=="1" set "task=01-PC-Model.bat"
if "%pick%"=="2" set "task=02-Check-Windows.bat"
if "%pick%"=="3" set "task=03-Repair-Windows.bat"
if "%pick%"=="4" set "task=04-System-Restore.bat"
if "%pick%"=="5" set "task=05-Windows-11-Recovery.bat"
if "%pick%"=="6" set "task=06-HP-Envy-Check.bat"
if "%pick%"=="7" set "task=07-Fan-and-Load.bat"
if "%pick%"=="8" set "task=08-Balanced-Power.bat"
if "%pick%"=="9" set "task=09-Service-Recovery.bat"
if "%pick%"=="10" set "task=10-Startup-Review.bat"
if "%pick%"=="11" set "task=11-App-Review.bat"
if "%pick%"=="12" set "task=12-Upgrade-Snapshot.bat"
if "%pick%"=="13" set "task=13-Export-Drivers.bat"
if "%pick%"=="14" set "task=14-Recovery-Tools.bat"
if "%pick%"=="15" set "task=15-Quiet-Profile.bat"
if "%pick%"=="16" set "task=16-Performance-Tools.bat"
if "%pick%"=="17" set "task=17-Measure-Performance.bat"
if "%pick%"=="18" set "task=18-Check-Kit.bat"
if "%pick%"=="19" set "task=19-Guide-Me.bat"
if "%pick%"=="20" set "task=20-Dashboard.bat"
if "%pick%"=="21" set "task=21-Event-History.bat"
if "%pick%"=="22" set "task=22-Hardware.bat"
if "%pick%"=="23" set "task=23-Memory.bat"
if "%pick%"=="24" set "task=24-Service-Help.bat"
if "%pick%"=="25" set "task=25-Undo-Service.bat"
if "%pick%"=="26" set "task=26-Boot-History.bat"
if "%pick%"=="27" set "task=27-Startup-Review.bat"
if "%pick%"=="28" set "task=28-Storage.bat"
if "%pick%"=="29" set "task=29-App-Dependencies.bat"
if "%pick%"=="30" set "task=30-Visual-Profile.bat"
if "%pick%"=="31" set "task=31-Health.bat"
if "%pick%"=="32" set "task=32-Service-Map.bat"
if "%pick%"=="33" set "task=33-Update-Check.bat"
if "%pick%"=="34" set "task=34-Connection.bat"
if "%pick%"=="35" set "task=35-Firewall.bat"
if "%pick%"=="36" set "task=36-Disconnect.bat"
if "%pick%"=="37" set "task=37-Defender.bat"
if "%pick%"=="38" set "task=38-Remote-Access.bat"
if not defined task exit /b 0
set "kitfile=%~dp0%task%"
if not exist "%kitfile%" (
 echo Missing file. Extract the whole RepairKit folder first.
 pause
 exit /b 1
)
for %%N in (2 3 9 13 24 25 35 37) do if "%pick%"=="%%N" goto admin
"%kitfile%"
exit /b
:admin
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Start-Process -FilePath $env:kitfile -Verb RunAs"
if errorlevel 1 pause
