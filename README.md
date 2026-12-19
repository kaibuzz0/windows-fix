# Windows Ultimate Fix Suite v3.0

## If someone may be connected now

Unplug Ethernet and USB tethering. Turn off Wi-Fi and cellular connections. Use another trusted device to change important passwords, sign out other sessions and enable multifactor authentication. If this PC is managed, contact IT. Windows 8 and 8.1 no longer receive regular security updates. Keep them offline for sensitive work and move to a supported system.

Open **OPEN-WINDOWS-FIX.bat > Security** on a trusted installation. These tools cannot establish that a compromised system is clean. If access is confirmed, use trusted recovery media to reinstall a supported OS before trusting the PC again.

- **Disconnect help (36)** opens Network Connections. Disable each active connection yourself. The button alone does not disconnect you.
- **Inbound shield (35)** shows effective settings first. On a personal PC with Windows Firewall, type SHIELD locally to enable it and block unsolicited inbound connections even where ordinary allow rules exist. This persists on all profiles. It does not stop outgoing traffic, remove malware or guarantee termination of existing sessions. File sharing, network printing and remote support may stop working. Review previous values in HKLM\SOFTWARE\WindowsFix\FirewallHistory. After recovery, use Windows Firewall > Turn Windows Firewall on or off to review the block-all checkbox for each relevant profile. Keep the firewall enabled. Never relax existing restrictions for convenience.
- **Review remote access (38)** opens system properties for manual changes. Disable unused Remote Desktop and Remote Assistance. Separately review installed remote support software with a trusted technician.
- **Defender full scan (37)** shows installed protection status when supported. Type SCAN to use existing definitions. Antivirus may quarantine threats. Use your active antivirus if Defender commands are unavailable. An old signature date limits confidence.

## Open the dashboard

Extract the whole ZIP and double-click **OPEN-WINDOWS-FIX.bat** in the top folder as your normal user. Keep the console window open. Choose **Diagnose**, leave **Check my computer** selected and click **Open selected task**. Read the first suggestion in Notepad. No repair runs on startup.

- **Diagnose > Connection check** (M then 34 in RepairKit) reads Windows internet status, Wi-Fi service state and active adapter settings. The report omits network names, IP addresses and hardware addresses. It does not test external servers, reset networking or change DNS. A VPN, a sign-in page or a managed network may affect the result. Use **Open saved reports** to find Connection-*.txt.
- **Diagnose > Health summary** (Y in RepairKit) gives one first step, additional warnings and unavailable readings. Leave the computer idle while it checks disk status, recent storage retries, free space, two Windows restart markers, device errors, selected services, CPU load and available memory. A normal snapshot cannot rule out a hardware fault. Reports are saved locally under `%LOCALAPPDATA%\WindowsFix` as Health-*.txt.
- **Diagnose > Battery, storage and cooling** (O) saves a hardware snapshot. Check storage warnings first. Battery capacity compares full capacity with original design. Thermal zones may be unrelated to CPU temperature. No fan controls are changed.
- **Diagnose > Memory and test history** (P) saves a RAM inventory and the latest available test result. Choose N to exit. To test, save your work, choose Y in the console and follow Windows restart options. Run the tool again after restarting and check the date. Missing results do not mean a pass.
- **Diagnose > Crash and update history** reviews 14 days of selected Windows events. Use **Open saved reports** to find the local text files. The report distinguishes missing access from zero matches. It cannot establish that an update caused a failure.
- **Repair > Windows Update check** reviews restart status, the Windows internet indicator, free space, service settings and up to 25 recent local update events. It reports error codes and marks older attempts for the same update ID. Missing history cannot establish success. The report does not verify server access, search for updates, clear caches or install software. Choose N to exit or Y to open Windows Update, where Windows may check automatically. For ongoing errors use the [Microsoft troubleshooter](https://support.microsoft.com/en-us/windows/experience/windows-update-troubleshooter).
- In the **RepairKit keyboard menu**, press M then two digits without Enter to choose any tool from 01 to 38. For example, M then 3 then 3 opens the update check. X cancels at either digit.
- **Repair > Service dependencies** (Z in RepairKit) shows what a service needs and what may stop working if it is disabled. Pick 1 for updates, 2 for Wi-Fi, 3 for audio, 4 for printing, 5 for Bluetooth or 6 for Xbox. You can also search by part of a name. The viewer follows direct and indirect Windows service links, up to 150 per direction per starting service. It saves a local Services-*.txt report. Missing links cannot prove that no app needs the service. For OneDrive use Improve speed > Startup suggestions.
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

Tasks open in separate windows. Finish one before starting another. Administrator prompts are expected for 02, 03, 09, 13, 24, 25, 35 and 37. If the dashboard cannot load, use the keyboard menu below.

> **Keyboard menu.** Extract the entire ZIP. Double-click the top-level `START-HERE.bat` normally and press **G**. Read the first suggestion in Notepad. Reopen the same launcher and press **M** for the numbered tools. Inside RepairKit, **J** runs the guided check directly. Skip the legacy debloat steps during recovery. See the [upgrade and recovery guide](RepairKit/Upgrade-and-Recovery.md) and [performance guide](RepairKit/HP-Performance.md). Tools 12 and 13 preserve configuration information and eligible driver packages only. Back up your personal files separately.

**The complete Windows optimization, debloating, and repair system**

Transform any Windows PC from slow, bloated, and annoying → fast, clean, and efficient.

## 🚀 Quick Start (30 Seconds)

**Just bought a new PC?** Run these in order:

```batch
:: 1. Remove all bloatware (5 minutes)
1-Debloat\Ultimate-Debloat.bat

:: 2. Optimize for speed (5 minutes)  
2-Performance\Performance-Optimizer.bat

:: 3. Run system repair (10 minutes)
3-Repair\Windows-Repair-Suite.bat

:: Done! Restart your PC.
```

## 📂 Complete Suite Structure

```
windows-fix/
│
├── START-HERE.bat              ← Run this first!
│
├── 1-DEBLOAT/                  ← Remove unwanted software
│   ├── Ultimate-Debloat.bat    ← MAIN DEBLOATER
│   ├── Quick-Debloat.bat         ← Safe, fast removal
│   ├── Privacy-Hardening.reg   ← Disable telemetry
│   └── App-Specific-Remover.bat
│
├── 2-PERFORMANCE/              ← Make Windows fast
│   ├── Performance-Optimizer.bat ← MAIN OPTIMIZER
│   ├── Gaming-Mode.bat         ← Ultimate gaming tweaks
│   ├── Service-Optimizer.bat   ← Disable unnecessary services
│   └── Registry-Speed-Tweaks.reg
│
├── 3-REPAIR/                   ← Fix broken Windows
│   ├── Windows-Repair-Suite.bat  ← MAIN REPAIR TOOL
│   ├── System-File-Repair.bat
│   ├── Network-Reset.bat
│   └── Windows-Update-Fix.bat
│
├── 4-PRIVACY/                  ← Stop Windows spying
│   ├── Telemetry-Disabler.bat
│   ├── Cortana-Killer.bat
│   ├── OneDrive-Remover.bat
│   └── Privacy-Settings.reg
│
├── 5-TOOLS/                    ← Individual utilities
│   ├── Context-Menu-Manager.bat
│   ├── Startup-Manager.bat
│   ├── System-Information.bat
│   └── Safe-Mode-Boot.bat
│
├── registry/                   ← Ready-to-use registry files
│   ├── Performance-Tweaks.reg
│   ├── Privacy-Tweaks.reg
│   ├── Gaming-Optimizations.reg
│   └── Context-Menu-Tweaks.reg
│
└── docs/
    ├── WHAT-EACH-SCRIPT-DOES.md
    ├── MANUAL-TWEAKS.md
    └── TROUBLESHOOTING.md
```

## 🎯 What This Fixes

### BLOATWARE REMOVAL
- ❌ Xbox Game Bar / Xbox Apps
- ❌ Cortana / Search / Voice
- ❌ OneDrive (optional)
- ❌ Skype / Teams
- ❌ Solitaire / Games
- ❌ News / Weather / Sports
- ❌ Movies & TV / Groove
- ❌ Paint 3D / 3D Viewer
- ❌ Mixed Reality
- ❌ Your Phone
- ❌ And 50+ more useless apps

### PERFORMANCE OPTIMIZATION
- ✅ Gaming Mode (maximum FPS)
- ✅ Workstation Mode (productivity)
- ✅ Visual Effects → Performance
- ✅ Services → Minimal
- ✅ Power Plan → High Performance
- ✅ Network → Low Latency
- ✅ Memory → Optimized
- ✅ Startup → Fast

### PRIVACY HARDENING
- 🔒 Telemetry = DISABLED
- 🔒 Data Collection = DISABLED
- 🔒 Location Tracking = DISABLED
- 🔒 Activity History = DISABLED
- 🔒 Cortana = REMOVED
- 🔒 Advertising ID = DISABLED
- 🔒 Windows Tips = DISABLED
- 🔒 Feedback = DISABLED

### SYSTEM REPAIR
- 🔧 System File Checker (SFC)
- 🔧 DISM Repair
- 🔧 Windows Update Fix
- 🔧 Network Reset
- 🔧 Component Store Cleanup
- 🔧 Corruption Repair

## 📖 Detailed Usage

### STEP 1: DEBLOAT (Remove Junk)

**Option A - Quick (Recommended for most users):**
```batch
1-Debloat\Ultimate-Debloat.bat
:: Select [1] Quick Debloat
```

Removes: Xbox, Skype, Solitaire, News, Weather, Tips, etc. (Safe)

**Option B - Full:**
```batch
1-Debloat\Ultimate-Debloat.bat
:: Select [2] Full Debloat
```

Removes: Above + Photos, Maps, Camera, Mail, Calendar, etc.

**Option C - Nuclear (Advanced only):**
```batch
1-Debloat\Ultimate-Debloat.bat
:: Select [3] Nuclear Option
```

Removes: Above + Store, Edge (some), basically everything. ⚠️ Dangerous

### STEP 2: OPTIMIZE (Make Fast)

**For Gaming:**
```batch
2-Performance\Performance-Optimizer.bat
:: Select [1] Gaming Mode
```

- Disables Game DVR
- Enables Game Mode
- Low latency network
- High performance power plan
- Disables mouse acceleration
- Optimizes services

**For Productivity:**
```batch
2-Performance\Performance-Optimizer.bat
:: Select [2] Workstation Mode
```

- Balanced visual effects
- Fast app launching
- Good multitasking
- Keeps search for file finding

### STEP 3: REPAIR (If Broken)

```batch
3-Repair\Windows-Repair-Suite.bat
:: Select [9] All-In-One Repair
```

Runs:
1. SFC /scannow
2. DISM ScanHealth
3. DISM RestoreHealth
4. Windows Update repair
5. System cleanup

Takes 20-45 minutes, fixes most Windows issues.

### STEP 4: PRIVACY (Stop Spying)

```batch
1-Debloat\Ultimate-Debloat.bat
:: Select [4] Privacy Hardening
```

Disables:
- All telemetry
- Data collection
- Location tracking
- Activity history
- Cortana
- Advertising ID
- Feedback
- Suggested content

## 🔧 Individual Tools

### Context Menu Manager
```batch
5-Tools\Context-Menu-Manager.bat
```
Adds useful right-click options:
- Copy To / Move To
- Take Ownership
- Open Command Here
- Open PowerShell Here

### Startup Manager
```batch
5-Tools\Startup-Manager.bat
```
Manage what starts with Windows:
- Disable unnecessary startup items
- Speed up boot time
- View impact of each item

### System Information
```batch
5-Tools\System-Information.bat
```
Display:
- Windows version
- Hardware specs
- Installed updates
- System health

## 📝 Registry Files (Double-click to apply)

| File | What It Does |
|------|--------------|
| `Performance-Tweaks.reg` | Make UI faster, better responsiveness |
| `Gaming-Optimizations.reg` | Low latency, disable DVR, gaming mode |
| `Privacy-Tweaks.reg` | Disable telemetry, tracking, Cortana |
| `Context-Menu-Tweaks.reg` | Add useful right-click options |
| `Indexing-Fast.reg` | Speed up Windows Search |

**To use:** Just double-click any `.reg` file → Click "Yes" → Done!

## ⚠️ Safety Information

### ✅ Safe to Run
- Quick Debloat
- Performance Optimizer (any mode)
- System Repair
- Privacy Hardening
- All registry tweaks

### ⚠️ Be Careful
- Full Debloat (removes more apps)
- Service Optimizer (can break features)
- Nuclear Option (removes almost everything)

### 🛑 Create Restore Point First!

Before making major changes:
```batch
:: Manual way:
1. Search "Create a restore point"
2. Click "Create..."
3. Name it "Before Cleanup"
4. Click "Create"
```

## 🎮 Gaming Optimization

### Best Settings for Gaming:

```batch
1. Run: 1-Debloat\Ultimate-Debloat.bat
   → Select [1] Quick Debloat
   → Also select [4] Privacy Hardening

2. Run: 2-Performance\Performance-Optimizer.bat
   → Select [1] Gaming Mode

3. Apply: registry\Gaming-Optimizations.reg

4. Restart PC
```

### Gaming Checklist:
- [ ] Game DVR disabled
- [ ] Xbox apps removed
- [ ] Visual effects = performance
- [ ] Power plan = high performance
- [ ] Mouse acceleration off
- [ ] Network optimized
- [ ] Unnecessary services disabled

## 💼 Workstation Optimization

### For Productivity:

```batch
1. Run: 1-Debloat\Ultimate-Debloat.bat
   → Select [1] Quick Debloat

2. Run: 2-Performance\Performance-Optimizer.bat
   → Select [2] Workstation Mode

3. Restart PC
```

## 🛡️ Privacy-First Setup

### Maximum Privacy:

```batch
1. Run: 1-Debloat\Ultimate-Debloat.bat
   → Select [3] Nuclear Option (if brave)
   → Select [4] Privacy Hardening

2. Run: 4-Privacy\Telemetry-Disabler.bat

3. Apply: registry\Privacy-Tweaks.reg

4. Restart PC
```

Your Windows now sends minimal data to Microsoft.

## 🔍 Troubleshooting

### "Script won't run"
- **Fix:** Right-click → Run as Administrator

### "Access denied"
- **Fix:** Disable Windows Defender real-time protection temporarily

### "Some apps still there"
- **Fix:** Run the specific app remover in `1-Debloat\`

### "Windows Update broken"
- **Fix:** Run `3-Repair\Windows-Update-Fix.bat`

### "No internet after debloat"
- **Fix:** Run `3-Repair\Network-Reset.bat`

### "Want apps back"
- **Fix:** Run `1-Debloat\Ultimate-Debloat.bat` → Select [7] Restore Defaults

## 📊 What Gets Removed (Detailed)

### Quick Debloat Removes:
- Xbox Game Bar
- Xbox Console Companion
- Groove Music
- Movies & TV
- Skype
- Microsoft Teams (personal)
- Office Hub
- OneNote
- Solitaire
- Bing News
- Bing Weather
- Bing Sports
- Get Started app
- Windows Tips

### Full Debloat Also Removes:
- Paint 3D
- 3D Viewer
- Mixed Reality Portal
- Print 3D
- Feedback Hub
- Your Phone
- Phone Companion
- People app
- Mail and Calendar
- Photos app
- Camera app
- Maps app
- Sound Recorder
- Sticky Notes
- Calculator

### Nuclear Also Removes:
- Microsoft Store
- Edge (consumer version)
- Cortana
- OneDrive
- Edge WebView
- Widgets (Win11)

## 🎯 Quick Fixes

| Problem | Solution |
|---------|----------|
| PC is slow | Run `2-Performance\Performance-Optimizer.bat` → Gaming Mode |
| Too much junk | Run `1-Debloat\Ultimate-Debloat.bat` → Quick Debloat |
| Privacy concerns | Run `1-Debloat\Ultimate-Debloat.bat` → Privacy Hardening |
| Windows broken | Run `3-Repair\Windows-Repair-Suite.bat` → All-In-One |
| Game stuttering | Apply `registry\Gaming-Optimizations.reg` |
| High RAM usage | Run `2-Performance\Performance-Optimizer.bat` → Service Optimizer |
| Slow boot | Run `5-Tools\Startup-Manager.bat` |
| No internet | Run `3-Repair\Network-Reset.bat` |

## 💡 Pro Tips

1. **Always restart** after major changes
2. **Create restore point** before Nuclear debloat
3. **Run as Administrator** or scripts will fail
4. **Disable antivirus** temporarily if scripts blocked
5. **Check Services** if something breaks after debloat
6. **Keep Store** if you want to reinstall apps later

## 🔄 Recovery

### If Something Breaks:

```batch
:: Option 1: System Restore
cmd
rstrui.exe
:: Select restore point before changes

:: Option 2: Reinstall removed apps
1-Debloat\Ultimate-Debloat.bat
→ Select [7] Restore Defaults

:: Option 3: Manual service restore
registry\Default-Services-Win10.reg
```

## 📋 Checklist: Fresh Windows Setup

- [ ] Install Windows updates first
- [ ] Run `1-Debloat\Ultimate-Debloat.bat` → Quick
- [ ] Run `2-Performance\Performance-Optimizer.bat` → Gaming/Workstation
- [ ] Apply `registry\Performance-Tweaks.reg`
- [ ] Apply `registry\Privacy-Tweaks.reg`
- [ ] Restart PC
- [ ] Install your actual software (browser, apps, etc.)
- [ ] Run `5-Tools\Startup-Manager.bat` to clean startup
- [ ] Enjoy fast, clean Windows!

## 🚫 What NOT to Remove

Unless you know what you're doing:
- **Windows Store** (needed to reinstall apps)
- **Edge** (some Windows features need it)
- **.NET Framework** (many apps need it)
- **Visual C++ Redistributables** (games/apps need them)
- **DirectX** (games need it)

## 📈 Version History

- **v3.0** - Complete rewrite, organized by category
- **v2.0** - Added debloating, performance modes
- **v1.0** - Initial repair tools

## 🎓 Learning Resources

Want to understand what these scripts do?

- `docs/WHAT-EACH-SCRIPT-DOES.md` - Detailed explanation
- `docs/MANUAL-TWEAKS.md` - Do it yourself guide
- `docs/TROUBLESHOOTING.md` - Fix common issues

## ⚖️ Legal

These scripts modify Windows settings and remove pre-installed software.

- ✅ Legal for personal use
- ✅ Legal on your own PC
- ⚠️ Check company policy before using on work PC
- ⚠️ Some apps are removed permanently (can be reinstalled from web)

---

**Windows Ultimate Fix Suite v3.0**

Transform Windows from bloated mess → optimized beast

**START HERE:** `START-HERE.bat`
