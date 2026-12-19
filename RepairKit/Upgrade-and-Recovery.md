# Windows Fix | Repair first, then tune

Extract the entire ZIP to a trusted local folder. Open RepairKit and double-click START-HERE.bat normally. Each key launches one task. Starred tools request elevation. Keep the regular account for per-user changes. Use the file numbers below or run the named files directly.

## If the PC is already unstable

1. Back up personal files to separate storage and verify that you can open copies. Keep encryption recovery keys privately. If overheating causes shutdowns, the fan grinds or the disk fails tests, stop and address hardware first.
2. Run 06 and 07. Use 14 R to correlate a failure with an update. Use 14 P to create a named restore point if protection is enabled. A point created now cannot undo earlier damage.
3. Run 02. For corruption run 03, restart, then repeat 02. For failures after disabling services use 09 only on known changes. For broad damage consider 04 with a known good point or 05 on supported Windows 11 builds.
4. If Windows will not start, use Windows Recovery Environment > Troubleshoot > Advanced options. Try Startup Repair, then consider System Restore or Uninstall Updates if the timing fits. These batch files require a running desktop.

## Before upgrading

- Confirm the exact SKU with 06. Check HP drivers for the target release and Microsoft PC Health Check for Windows 11. Do not assume CoolSense, graphics or sleep support will carry over. Ordinary Windows 8/8.1 and Windows 10 Home/Pro releases are past standard support. Check your specific edition and security coverage before choosing an OS.
- Preserve a restorable full disk image separately with tested recovery media. Tool 14 B opens recovery options. Creating a recovery USB erases the chosen USB. Use a separate empty device, never the backup drive.
- On a working system run 12 B and enter the external drive letter. Verify WindowsFix\Before.txt. If already broken, label the saved folder accordingly. A snapshot is an inventory, not a working factory configuration. Keep the folder private.
- Run 13 on Windows 10 build 14393 or newer. Check the new Drivers folder for INF files. On earlier releases save compatible vendor installers separately. Save HP apps and network installers separately on every release. Disconnect backup storage before setup.

## After upgrading

1. Check Wi-Fi, audio, brightness, sleep/wake, touchpad, USB, printing and fan noise at idle. Run 12 C with the same backup drive. Read Changes.txt in the new timestamped directory. A version change alone is normal. Compare errors with 06.
2. For a specific failure, try Windows Update and compatible HP software. Use 14 D > affected device > Properties > Driver > Roll Back Driver when available. To recover a missing driver from your own compatible export, use Update driver > Browse my computer, select only the relevant package folder and include subfolders. Do not force unmatched drivers. Restart and retest one device at a time.
3. For a serious regression, check Settings > Recovery > Go back promptly. Usually available for 10 days after an eligible upgrade. Preserve Windows.old and $windows.~BT. Avoid storage cleanup during the rollback window. Back up new files first. Later-installed apps and drivers may be removed.

## Tune after recovery

Record idle readings from 07 and time one real task twice on AC. Change one thing, reboot and repeat. See HP-Performance.md for app and startup review.

- Use 10 for startup and 11 for unwanted apps. Avoid removing shared components. Use 16 M to identify sustained activity.
- Try 08 Balanced first. Undo it before 15. Use 16 V to reduce animation effects individually. Record earlier selections for reversal. Use 16 O to inspect drive status. Leave media-specific optimization to Windows.
- Optional 15 T duplicates the active plan and requests 85% maximum processor state on AC and battery. Only try it from a normal plan with higher limits. It may slow work, have no effect or be unavailable. This is not a fan repair. Use 15 U to switch back, then 16 P to remove only the inactive test copy. If switching fails, select the previous plan manually in Power Options. IDs are saved in %LOCALAPPDATA%\WindowsFix-Quiet.txt. Undo experiments before upgrading.

[Microsoft driver export](https://learn.microsoft.com/windows-hardware/drivers/devtest/pnputil-command-syntax) | [Rollback](https://support.microsoft.com/en-us/windows/deployment/install-upgrade/go-back-to-the-previous-version-of-windows) | [Windows 11 requirements](https://support.microsoft.com/en-us/windows/experience/compatibility/windows-11-on-devices-that-don-t-meet-minimum-system-requirements)
