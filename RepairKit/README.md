# Windows repair kit

> **Repair first.** Extract the ZIP and open `RepairKit\START-HERE.bat` normally. Start with 06 and 07 for HP hardware and workload checks, then 02 for Windows integrity. Skip the legacy debloat steps during recovery. See the [upgrade and recovery guide](Upgrade-and-Recovery.md) and [performance guide](HP-Performance.md). Tools 12 and 13 preserve configuration information and eligible driver packages only. Back up your personal files separately.

## Check the kit and measure changes

Open START-HERE.bat normally. Choose **I (18)** after extracting the ZIP. This checks the 18 menu targets and parses their inline PowerShell commands without executing them. It cannot verify driver support, file authenticity, CMD behavior or repair success. For an error, record the filename and message before making changes.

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
