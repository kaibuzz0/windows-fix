@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
powershell.exe -NoProfile -Command "if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {exit 1}"
if errorlevel 1 (
 echo Right-click this file and choose Run as administrator. Windows PowerShell is required.
 pause
 exit /b 1
)
if exist "%SystemRoot%\System32\winpeshl.ini" echo Use only in the installed Windows desktop.
reg.exe query "HKLM\SYSTEM\CurrentControlSet\Control\MiniNT" >nul 2>&1
if not errorlevel 1 (
 echo Start your installed Windows desktop first.
 pause
 exit /b 1
)
echo INBOUND SHIELD - Personal computers only. Use at the laptop, not remotely.
echo Blocks unsolicited inbound connections including normal exceptions.
echo Can interrupt network printing, file sharing and remote support.
echo Does not block outgoing traffic or remove malware. Disconnect first if attacked.
echo Skip on managed computers or if another firewall manages your security.
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Import-Module NetSecurity -ErrorAction Stop; $names=@('Domain','Private','Public'); function ShowPolicy {Get-NetFirewallProfile -PolicyStore ActiveStore | Format-Table Name,Enabled,DefaultInboundAction,AllowInboundRules,DefaultOutboundAction -AutoSize}; ShowPolicy; if ((Read-Host 'Type SHIELD to apply to all three profiles, or Enter to exit') -cne 'SHIELD') {exit 0}; if ((Get-CimInstance Win32_ComputerSystem).PartOfDomain) {throw 'Domain managed PC. Contact your administrator.'}; $old=@(Get-NetFirewallProfile -PolicyStore PersistentStore | Select-Object Name,Enabled,DefaultInboundAction,AllowInboundRules); if ($old.Count -ne 3) {throw 'Cannot read all local profiles'}; $key='HKLM:\SOFTWARE\WindowsFix\FirewallHistory'; if (!(Test-Path $key)) {New-Item -Path $key -Force | Out-Null}; $stamp=Get-Date -Format 'yyyyMMdd-HHmmss'; $saved=($old | ConvertTo-Csv -NoTypeInformation) -join [Environment]::NewLine; New-ItemProperty -Path $key -Name $stamp -Value $saved -PropertyType String | Out-Null; if ((Get-ItemProperty -Path $key).$stamp -cne $saved) {throw 'Could not verify previous settings'}; Write-Host 'Saved previous local policy values:' $stamp; try {Set-NetFirewallProfile -PolicyStore PersistentStore -Name $names -Enabled True -DefaultInboundAction Block -AllowInboundRules False; $actual=@(Get-NetFirewallProfile -PolicyStore ActiveStore); foreach ($n in $names) {$p=$actual | Where-Object Name -eq $n; if (!$p -or [string]$p.Enabled -ne 'True' -or [string]$p.DefaultInboundAction -ne 'Block' -or [string]$p.AllowInboundRules -ne 'False') {throw ('Policy not verified for '+$n)}}; Write-Host 'Inbound shield settings verified on all three profiles. Outbound settings unchanged.'} catch {Write-Warning 'Settings may be partially applied. Stay disconnected and review Windows Firewall.'; throw} finally {ShowPolicy}"
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo Action incomplete. Review the message above before continuing.
pause
exit /b 1
