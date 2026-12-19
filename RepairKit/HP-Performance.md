# HP ENVY recovery and performance

Start here instead of the old debloat scripts. Extract the folder. Run 06 through 11 individually as your normal account except 09, which needs Run as administrator. Use only on your own unmanaged Windows desktop. No script here installs drivers, edits fan controls or automatically removes apps.

## 1. Find the bottleneck

Back up files first. If the drive clicks, the machine shuts off from heat or there is a burning smell, power down and get hardware service. Use a hard flat surface and keep vents clear. For grinding or a fan error, stop tuning and check the fan.

Run 06 to confirm product number and check device errors. Run 07 after five idle minutes on AC. Photograph results locally. Record time from sign-in until usable, fan noise, CPU, free memory and disk queue. Repeat under the same conditions after each change. The disk status field cannot rule out a failing drive.

- Same busy process in all three samples? Check its publisher in Task Manager. Allow updates and indexing to finish. Do not kill Windows processes.
- Low available memory together with heavy disk use? Close tabs and unnecessary launchers. Leave virtual memory system-managed.
- Persistent disk queue and lag? Check Task Manager > Performance > Disk. Back up before running HP storage diagnostics. If still using a mechanical disk, verify SSD compatibility before buying anything.
- Quiet CPU but loud fan? Check vents, cooling hardware and graphics driver errors. At power-on try Esc then F2 for HP diagnostics if installed. Run available quick tests. Record any failure ID privately.

## 2. Test power behavior

08 saves the current plan GUID under Local AppData as WindowsFix-PreviousPlan.txt before switching. B selects the existing Balanced plan. U returns to the previous plan from the same account. This does not reset customized plan settings. If unavailable, inspect Power Options manually. Never suppress fan speed to hide overheating.

HP documents CoolSense for supported Windows 10 hardware. An installed entry does not prove Windows 11 compatibility. Confirm the SKU and OS on HP's site before installing anything. Do not force legacy thermal drivers or flash firmware as a performance tweak.

## 3. Recover selected services

09 lists disabled services, then offers only printing, update transfer, Windows Update and selected Xbox services. Enter a service name only if you personally disabled it and need that feature. Manual permits demand start. It does not restore all factory defaults. For printing, use services.msc to start Print Spooler and test printing. For updates, test Check for updates. Xbox services can stay untouched if gaming works or is unused. Do not change policy-managed services. To undo a change use services.msc as described on screen.

For widespread changes prefer 04 with a point from before the tweaks. 03 repairs system files but cannot reverse arbitrary registry edits. A Windows 11 repair reinstall can retain unwanted settings too.

## 4. Reduce startup work

Use 10. Start with chat clients, game launchers and vendor promotions. Disable one startup entry at a time, restart, compare with 07 and re-enable if there is no benefit. For OneDrive, verify sync and keep a separate local copy of important files before unlinking. Never delete the synced folder as cleanup.

## 5. Remove only proven clutter

11 lists desktop software by estimated size and selected Store apps. Use D for desktop programs or A on Windows 10/11 for Installed apps. On Windows 8/8.1 use Start to review Store apps. Try unused trialware, games and duplicate utilities first. Removing an idle app mostly frees storage. Keep AMD components, HP hardware support, Visual C++, .NET, WebView, security, Store and shared frameworks. Review Xbox dependencies before removing anything if you use Game Pass. Uninstalling can erase local data. Save installers, licenses and saves first. OneDrive is integrated in Windows 8.1.

[HP CoolSense](https://support.hp.com/hr-en/document/ish_9144049-9144107-16) | [HP drivers](https://support.hp.com/us-en/drivers) | [HP hardware tests](https://support.hp.com/th-en/document/ish_2854458-2733239-16) | [Microsoft OneDrive](https://support.microsoft.com/en-au/onedrive/turn-off-disable-or-uninstall-onedrive)
