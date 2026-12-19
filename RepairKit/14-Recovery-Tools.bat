@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo P - System Protection: create a restore point before tuning
echo R - Reliability Monitor: review crashes and failed updates
echo D - Device Manager: inspect errors or roll back one driver
echo B - Recovery drive options via Control Panel
echo X - Exit
choice.exe /C PRDBX /N /M "Select one: "
set "pick=%errorlevel%"
if "%pick%"=="1" start "" SystemPropertiesProtection.exe
if "%pick%"=="2" start "" perfmon.exe /rel
if "%pick%"=="3" start "" devmgmt.msc
if "%pick%"=="4" start "" control.exe /name Microsoft.Recovery
exit /b 0
