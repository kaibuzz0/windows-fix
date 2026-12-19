@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
echo V - Visual effects: record your current choices before adjusting animations
echo M - Resource Monitor: check CPU, disk and memory by process
echo O - Optimize Drives: review media type and Windows optimization status
echo P - Power Options: select your usual plan or remove inactive test copies
echo X - Exit
choice.exe /C VMOPX /N /M "Select one: "
set "pick=%errorlevel%"
if "%pick%"=="1" start "" SystemPropertiesPerformance.exe
if "%pick%"=="2" start "" resmon.exe
if "%pick%"=="3" start "" dfrgui.exe
if "%pick%"=="4" start "" powercfg.cpl
exit /b 0
