@echo off
setlocal EnableExtensions DisableDelayedExpansion
if exist "%~dp0RepairKit\20-Dashboard.bat" "%~dp0RepairKit\20-Dashboard.bat"
echo Extract the entire ZIP first. Keep the RepairKit folder next to this file.
pause
exit /b 1
