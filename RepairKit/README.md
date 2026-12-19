# Windows repair kit

## Open the dashboard

Extract the whole ZIP and double-click **OPEN-WINDOWS-FIX.bat** in the top folder as your normal user. Keep the console window open. Choose **Diagnose**, leave **Check my computer** selected and click **Open selected task**. Read the first suggestion in Notepad. No repair runs on startup.

- **Diagnose > Battery, storage and cooling** (O) saves a hardware snapshot. Check storage warnings first. Battery capacity compares full capacity with original design. Thermal zones may be unrelated to CPU temperature. No fan controls are changed.
- **Diagnose > Memory and test history** (P) saves a RAM inventory and the latest available test result. Choose N to exit. To test, save your work, choose Y in the console and follow Windows restart options. Run the tool again after restarting and check the date. Missing results do not mean a pass.
- **Diagnose > Crash and update history** reviews 14 days of selected Windows events. Use **Open saved reports** to find the local text files. The report distinguishes missing access from zero matches. It cannot establish that an update caused a failure.
- **Repair > Undo service change** (R inside RepairKit) restores one previously disabled startup setting. Choose a number, then type UNDO only if you want that feature disabled again. Enter cancels. This does not stop running services. Effects may appear after a restart.
- Tools 09 and 24 now save the latest Disabled-to-Manual change per service under `HKLM\SOFTWARE\WindowsFix\ServiceUndo` before changing it. Pending entries are ineligible until verified. Undo requires the same Windows build and current Manual mode. It cannot detect a later change back to Manual. Review the UTC timestamp. Earlier repairs, service restarts, unrelated settings and upgrades are outside this undo history.
- **Repair > Fix a feature** (Q inside RepairKit) requests administrator access. Choose 1 for updates, 2 for Wi-Fi, 3 for sound, 4 for printing or 5 for Bluetooth. Press Enter after inspection to leave settings unchanged. A stopped service can be normal. On a personal PC, use ENABLE only to reverse your own disabling of that service. This sets Manual, which may differ from the original default. To reverse it use services.msc and restore Disabled. START or RESTART can interrupt connectivity, playback or printing. Use the laptop directly, save work and keep a wired input option available. Never interrupt active updates. Verify the actual feature afterward. For update errors try the [Microsoft troubleshooter](https://support.microsoft.com/en-us/windows/experience/windows-update-troubleshooter).
- **Repair** starts with a Windows integrity scan. Back up personal files before changing settings.
- **Improve speed > Reduced motion** (W) displays three animation settings for your account. Type A to save and turn them off, or press Enter to cancel. Reopen and type U to turn previously enabled effects back on. Effects originally off are left alone. If you changed motion preferences afterward, review the saved values before undoing. The backup is `%LOCALAPPDATA%\WindowsFix\VisualProfile.txt` in menu, drop-down and client-area order. A 1 means enabled. If a write fails, the tool attempts to reverse changes and retains the backup. Some apps ignore these Windows preferences. Compare how menus feel rather than expecting a CPU or boot-time gain.
- **Improve speed > Boot history** (S) reads up to 20 recent Windows performance events. Type B once to save the latest one to three recorded boots. **Startup suggestions** (T) groups visible registrations by name. It does not verify publishers or change startup settings. Use **Review startup apps** to disable one optional launcher. Restart normally, wait five minutes and reopen Boot history. A negative change means the newer median was faster. Repeat with similar conditions. Use Enable in Task Manager to reverse the change.
- Reports are local. Rename `%LOCALAPPDATA%\WindowsFix\BootBaseline.csv` to start over if the reference event expires or Windows changes builds. When no usable event is available, measure sign-in to desktop manually. The separate tool 17 measures idle load.
- **Improve speed > Storage usage** (U) checks fixed drives and seven common local profile folders. It skips links and offline entries. Each folder has a soft limit of six seconds or 50,000 files. Partial totals and logical file sizes do not predict recoverable space. No file names are recorded.
- **Improve speed > App dependencies** (V) lists installer estimates and direct Store package references for this account. Review shared components before uninstalling anything. It cannot determine every desktop dependency or whether you use an app. Both tools only create local reports. Use **Open saved reports** to review them. App names can reveal personal information.
- **Improve speed** starts with a measurement. Try one change at a time.
- **Upgrade** starts with identifying the PC. Check OS support separately. Driver exports and inventories do not replace a backup.

Tasks open in separate windows. Finish one before starting another. Administrator prompts are expected for 02, 03, 09, 13, 24 and 25. If the dashboard cannot load, use the keyboard menu below.

> **Keyboard menu.** Extract the entire ZIP. Double-click the top-level `START-HERE.bat` normally and press **G**. Read the first suggestion in Notepad. Reopen the same launcher and press **M** for the numbered tools. Inside RepairKit, **J** runs the guided check directly. Skip the legacy debloat steps during recovery. See the [upgrade and recovery guide](Upgrade-and-Recovery.md) and [performance guide](HP-Performance.md). Tools 12 and 13 preserve configuration information and eligible driver packages only. Back up your personal files separately.

## Guided report

Reports stay under `%LOCALAPPDATA%\WindowsFix` as Check-*.txt. The check uses five short CPU samples and flags 25% average CPU at idle, under 750 MB available memory or under 10 GB free space as prompts for further review. These thresholds are approximate. Device codes can reflect intentional changes. Unavailable readings are listed separately. A normal disk status does not establish drive health. The check cannot measure fan RPM, prove CoolSense compatibility or detect all damage. Share just the first suggestion and any device error codes if you need help.

## Check the kit and measure changes

Open START-HERE.bat normally. Choose **I (18)** after extracting the ZIP. This checks the 23 menu targets and parses their inline PowerShell commands without executing them. It cannot verify driver support, file authenticity, CMD behavior or repair success. For an error, record the filename and message before making changes.

Choose **H (17)** and type **B** for an initial measurement after five idle minutes. Keep the same power source, apps and workload, make one change, restart, wait the same time and run **H** then **C**. Repeat C to distinguish a persistent change from background activity. The ten samples take at least 30 seconds. Lower idle CPU or disk queues and more available memory may indicate lighter background work. Check the time for a real task as well. BusyProcess is the busiest sampled process, which may include this tool. No fan or temperature readings are inferred.

Open **Win+R** and enter `%LOCALAPPDATA%\WindowsFix\Measurements` for local timestamped reports and Baseline.csv. Rename the CSV to start fresh. Use the same account and regional number format. Only share the summary table if you prefer to keep process names private. Tool 12 is separate and records configuration on external storage for upgrade comparisons.

For bootable Windows 8, 8.1, 10 and 11 desktops with Windows PowerShell. English prompts. The recovery shortcut is for Windows 11 only. Scripts are independent. Extract the ZIP first. Skip the repository's debloat and optimization steps for recovery.

1. Double-click **01-PC-Model.bat**. Note the manufacturer, model, Windows edition and build. No serial number needed.
2. Right-click **02-Check-Windows.bat** and choose **Run as administrator**. Read both summaries. If both are clean and the problem persists, record the symptom and any error code.
3. For corruption, back up personal files, plug in, connect to the internet and run **03-Repair-Windows.bat** as administrator. Confirm with Y. Leave it running even if progress pauses. DISM may use Windows Update. SFC follows successful image repair. Restart manually and repeat step 2. If DISM cannot find source files, save the code and obtain matching Windows installation media before attempting a source repair. Older releases may lack online repair sources.
4. Optional alternatives below. Do not run every file in sequence. Save your BitLocker recovery key privately before recovery. If the drive is failing or repeatedly disconnecting, prioritize data recovery before scans or repairs.

**04-System-Restore.bat** opens the wizard for a known good restore point, if one exists. Review affected programs. Cancel to leave things unchanged.

**05-Windows-11-Recovery.bat** opens Settings. On supported Windows 11 systems, **Fix problems using Windows Update > Reinstall now** reinstalls the current version while keeping apps, files and settings. If missing, stop and check your build and management policy. Reset PC can remove apps even with Keep my files.

These tools do not restore manufacturer software, reverse every tweak, or recreate factory settings. If Windows cannot start, use Windows Recovery Environment > Troubleshoot > Advanced options > Startup Repair instead of running these scripts there.

[Microsoft system file repair](https://support.microsoft.com/en-us/windows/experience/backup-recovery/using-system-file-checker-in-windows) | [Windows 11 repair reinstall](https://support.microsoft.com/en-us/windows/deployment/install-upgrade/fix-issues-by-reinstalling-the-current-version-of-windows)
