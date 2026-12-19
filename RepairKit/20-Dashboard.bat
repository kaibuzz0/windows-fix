@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\WindowsPowerShell\v1.0"
set "kitroot=%~dp0"
set "WFTask1=0|Check my computer|19-Guide-Me.bat|Start here. Leave the PC idle. Read the first suggestion in the local Notepad report."
set "WFTask2=0|Health summary|31-Health.bat|Leave the PC idle. Review storage warnings, pending restart indicators, device flags, services and load in one report."
set "WFTask3=0|Crash and update history|21-Event-History.bat|See the last 14 days of crashes, hardware reports and updates in a local text report."
set "WFTask4=0|Battery, storage and cooling|22-Hardware.bat|Review drive status, battery capacity and available thermal sensors. Missing readings are not a pass."
set "WFTask5=0|Memory and test history|23-Memory.bat|See installed RAM and the latest test result. Choose N to finish or Y to open Windows Memory Diagnostic after saving work."
set "WFTask6=0|Check HP devices|06-HP-Envy-Check.bat|Look for your model, Windows build and device errors. No drivers are changed."
set "WFTask7=0|Investigate fan noise|07-Fan-and-Load.bat|See which apps use the CPU. This cannot measure fan speed or temperature."
set "WFTask8=0|Check the repair kit|18-Check-Kit.bat|Check the menu files and PowerShell syntax. No repairs will run."
set "WFTask9=1|Check Windows files|02-Check-Windows.bat|Scan first. Wait for both summaries. Only choose repair if Windows reports corruption."
set "WFTask10=1|Fix a feature|24-Service-Help.bat|Choose updates, Wi-Fi, sound, printing or Bluetooth. Review services and dependencies before confirming one change."
set "WFTask11=1|Repair Windows files|03-Repair-Windows.bat|Back up files, connect power and internet, then confirm in the next window. Restart manually afterward."
set "WFTask12=1|Recover a service|09-Service-Recovery.bat|Only recover a service you disabled yourself. Type its name in the next window."
set "WFTask13=1|Undo service change|25-Undo-Service.bat|Review recorded changes from tools 09 and 24. Undo restores Disabled for one service and may break that feature."
set "WFTask14=1|Restore point or driver|14-Recovery-Tools.bat|P creates a restore point through System Protection. D opens Device Manager for driver rollback."
set "WFTask15=1|Restore earlier settings|04-System-Restore.bat|Use a known good restore point. Review affected apps and drivers before confirming."
set "WFTask16=1|Windows 11 recovery|05-Windows-11-Recovery.bat|Opens Settings. Avoid Reset PC if you need to keep your apps."
set "WFTask17=2|Measure speed|17-Measure-Performance.bat|Choose B before changing anything. After one change and a restart, choose C to compare."
set "WFTask18=2|Reduced motion|30-Visual-Profile.bat|A saves your current animation settings and reduces motion. Reopen and type U to restore previously enabled effects."
set "WFTask19=2|Boot history|26-Boot-History.bat|B saves a baseline. After one change, restart and wait five minutes. Open again to compare recorded starts."
set "WFTask20=2|Startup suggestions|27-Startup-Review.bat|Review optional launchers, sync and hardware entries. Check the publisher in Task Manager before disabling anything."
set "WFTask21=2|Review startup apps|10-Startup-Review.bat|Disable one optional launcher in Task Manager. Enable it again to undo."
set "WFTask22=2|Storage usage|28-Storage.bat|Check drive space and selected personal folders. Partial totals exclude some items. No files removed."
set "WFTask23=2|App dependencies|29-App-Dependencies.bat|Review desktop size estimates and Store package links. Blank dependency lists do not guarantee safe removal."
set "WFTask24=2|Review installed apps|11-App-Review.bat|Review the list first. Uninstalling an app can remove data. Keep HP and AMD components."
set "WFTask25=2|Test Balanced power|08-Balanced-Power.bat|B selects Balanced. U restores your previous plan. Undo before trying Quiet."
set "WFTask26=2|Test quieter operation|15-Quiet-Profile.bat|T tries a processor limit that may slow work. U restores the original plan."
set "WFTask27=2|Inspect slowdowns|16-Performance-Tools.bat|Choose M for Resource Monitor or V for visual effects. Record your settings before changing them."
set "WFTask28=3|Identify this PC|01-PC-Model.bat|Check your exact model and target Windows support first. Back up personal files and a full disk image separately."
set "WFTask29=3|Prepare recovery|14-Recovery-Tools.bat|P opens System Protection. B opens recovery options. Creating a recovery USB erases that USB."
set "WFTask30=3|Save or compare settings|12-Upgrade-Snapshot.bat|Use a separate drive. Choose B before upgrading and C afterward. This is an inventory only."
set "WFTask31=3|Export drivers|13-Export-Drivers.bat|Windows 10 version 1607 or newer. Save packages to external storage. Check compatibility before reuse."
set "WFTask32=3|Check devices after upgrade|06-HP-Envy-Check.bat|Compare device errors with earlier results. Avoid forcing older drivers."
echo Opening Windows Fix. Leave this window open until the dashboard closes.
powershell.exe -NoProfile -STA -Command "$ErrorActionPreference='Stop'; Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; [Windows.Forms.Application]::EnableVisualStyles(); $f=New-Object Windows.Forms.Form; $f.Text='Windows Fix  /  Repair and performance'; $f.Font=New-Object Drawing.Font('Segoe UI',10); $f.StartPosition='CenterScreen'; $f.ClientSize=New-Object Drawing.Size(712,505); $f.AutoScroll=$true; $f.BackColor=[Drawing.Color]::WhiteSmoke; function Control($type,$x,$y,$w,$h,$title){$c=New-Object ('Windows.Forms.'+$type); $c.SetBounds($x,$y,$w,$h); $c.Text=$title; $f.Controls.Add($c); return $c}; $heading=Control Label 18 14 670 32 'Windows Fix     /     Choose a goal, then select one task.'; $heading.ForeColor=[Drawing.Color]::MidnightBlue; $tabs=@(); $titles=@('Diagnose','Repair','Improve speed','Upgrade'); $rows=1..32 | ForEach-Object {[Environment]::GetEnvironmentVariable(('WFTask'+$_))}; function ShowGroup($index){$list.Items.Clear(); foreach ($r in $rows){$parts=$r -split '[|]'; if ([int]$parts[0] -eq $index){[void]$list.Items.Add($parts[1])}}; foreach ($t in $tabs){$t.BackColor=[Drawing.Color]::White; $t.ForeColor=[Drawing.Color]::MidnightBlue}; $tabs[$index].BackColor=[Drawing.Color]::MidnightBlue; $tabs[$index].ForeColor=[Drawing.Color]::White; $list.SelectedIndex=0}; foreach ($i in 0..3){$b=Control Button (18+170*$i) 50 165 44 $titles[$i]; $b.Tag=$i; $b.FlatStyle='Flat'; $b.Add_Click({ShowGroup ([int]$this.Tag)}); $tabs+=$b}; $list=Control ListBox 18 112 674 160 ''; $list.IntegralHeight=$false; $list.Height=160; $detail=Control Label 18 282 674 90 ''; $run=Control Button 18 375 320 46 'Open selected task'; $run.BackColor=[Drawing.Color]::Teal; $run.ForeColor=[Drawing.Color]::White; $run.FlatStyle='Flat'; $status=Control Label 18 433 675 64 'If unsure, open Check my computer. Each task opens in its own window.'; $reports=Control Button 356 375 336 46 'Open saved reports'; $reports.Add_Click({try {$folder=Join-Path $env:LOCALAPPDATA 'WindowsFix'; if (Test-Path -LiteralPath $folder -PathType Container){Start-Process explorer.exe -ArgumentList ([string][char]34+$folder+[char]34)} else {$status.Text='No report folder yet. Run Check my computer first.'}} catch {$status.Text=$_.Exception.Message}}); $list.Add_SelectedIndexChanged({if ($list.SelectedIndex -lt 0){return}; foreach ($r in $rows){$a=$r -split '[|]'; if ($a[1] -eq $list.SelectedItem){$detail.Text=$a[3]; $run.Tag=$a[2]; $run.Text='Open selected task'; break}}}); $run.Add_Click({try {$name=$this.Tag; $path=Join-Path $env:kitroot $name; if (!(Test-Path -LiteralPath $path -PathType Leaf)){throw 'Missing file. Extract the whole ZIP first.'}; $status.Text='Finish the task in the other window before opening another.'; if ($name.Substring(0,2) -in '02','03','09','13','24','25'){Start-Process -FilePath $path -Verb RunAs} else {Start-Process -FilePath $path}} catch {$status.Text='Could not start task. '+$_.Exception.Message}}); $f.AcceptButton=$null; ShowGroup 0; [void]$f.ShowDialog(); $f.Dispose()"
if not errorlevel 1 exit /b 0
echo Dashboard unavailable. Opening the numbered menu instead.
if exist "%~dp0START-HERE.bat" "%~dp0START-HERE.bat"
pause
exit /b 1
