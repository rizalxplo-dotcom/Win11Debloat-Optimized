# Win11Debloat — How-To Guide

Comprehensive guide for all Win11Debloat features, including the new RAM optimization, service management, and multi-brand OEM removal capabilities.

---

## Table of Contents

- [Getting Started](#getting-started)
- [RAM Optimization](#ram-optimization)
- [OEM Bloatware Removal](#oem-bloatware-removal)
- [Service Management](#service-management)
- [Privacy & Telemetry](#privacy--telemetry)
- [AI Features Control](#ai-features-control)
- [All New Parameters](#all-new-parameters)
- [Dry-Run & Safety](#dry-run--safety)
- [Undo / Reverting Changes](#undo--reverting-changes)
- [Troubleshooting](#troubleshooting)

---

## Getting Started

### Prerequisites
- Windows 10 or Windows 11
- Administrator privileges (the script will prompt for elevation if needed)
- PowerShell 5.1 or later (included with Windows)

### Running the Script
```powershell
# Option 1: Right-click Run.bat → Run as administrator

# Option 2: PowerShell (recommended for parameters)
Set-ExecutionPolicy Unrestricted -Scope Process -Force
.\Win11Debloat.ps1

# Option 3: With specific parameters
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

---

## RAM Optimization

### The Problem
A fresh Windows 11 installation often consumes **6GB+ RAM at idle** due to:
- SysMain (Superfetch) preloading apps into memory
- Windows Search indexing service running continuously
- AI services (Copilot, Recall, WSAIFabricSvc) consuming background RAM
- Widgets running a full Chromium (WebView2) engine
- Telemetry and diagnostic tasks

### Quick Fix: One Command

```powershell
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

This single command **automatically applies all 9 RAM-targeted tweaks**:

| Tweak Applied | Estimated RAM Savings |
|---|---|
| Disable SysMain (Superfetch) | 1-2 GB |
| Disable Windows Search Indexing | 100-300 MB |
| Disable AI Service Auto-Start | 200-400 MB |
| Disable Windows Recall | 200-500 MB |
| Disable Copilot | 100-200 MB |
| Remove Widgets (WebView2) | 150-300 MB |
| Disable Telemetry Tasks | 50-100 MB |
| Disable Delivery Optimization | 50-100 MB |
| Disable Activity History | 20-50 MB |
| **Total Potential Savings** | **~1.5-4 GB** |

### Individual RAM Tweaks

If you want more control, use individual parameters:

```powershell
# Disable SysMain only (biggest single impact)
.\Win11Debloat.ps1 -DisableSysMain

# Disable search indexing (search still works, just not pre-indexed)
.\Win11Debloat.ps1 -DisableSearchIndexing

# Disable hibernation (frees disk space equal to RAM size)
.\Win11Debloat.ps1 -DisableHibernation

# Disable Activity History (stops background data collection)
.\Win11Debloat.ps1 -DisableActivityHistory

# Combine multiple tweaks
.\Win11Debloat.ps1 -DisableSysMain -DisableSearchIndexing -DisableActivityHistory
```

> **Note**: `-DisableHibernation` is **not** included in `-OptimizeRAM` because laptop users may depend on hibernate. Add it manually if you don't use hibernate/sleep.

---

## OEM Bloatware Removal

Win11Debloat now supports **5 major PC brands** for OEM software removal.

> **Note**: Store/Appx packages are removed automatically. Selected Win32 OEM apps are removed via WinGet when available (`Dell.CommandUpdate`, `Dell.Optimizer`, `Asus.ArmouryCrate`); other Win32 OEM apps are not touched and may need the vendor uninstaller. See the full limitations below.

### By Brand

```powershell
# HP (20 apps: SupportAssist, AIExperienceCenter, JumpStarts, etc.)
.\Win11Debloat.ps1 -RemoveHPApps

# Dell (7 Store apps + 2 Win32 apps: SupportAssist, CommandUpdate, Optimizer, PartnerPromo, etc.)
.\Win11Debloat.ps1 -RemoveDellApps

# Lenovo (4 apps: Vantage, VantageService, LenovoID, LenovoNow)
.\Win11Debloat.ps1 -RemoveLenovoApps

# Asus / ROG (5 Store apps + 1 Win32 app: MyASUS, SystemControl, BatteryHealth, ArmouryCrate)
.\Win11Debloat.ps1 -RemoveAsusApps

# Acer (4 apps: Portal, QuickAccess, AcerCare, CollectionS)
.\Win11Debloat.ps1 -RemoveAcerApps
```

### Remove All Brands at Once

```powershell
.\Win11Debloat.ps1 -RemoveHPApps -RemoveDellApps -RemoveLenovoApps -RemoveAsusApps -RemoveAcerApps
```

### Apps Removed Per Brand

<details>
<summary><b>Dell (9 apps)</b></summary>

| App | Package ID |
|---|---|
| Dell SupportAssist | `DellInc.DellSupportAssistforPCs` |
| Dell Digital Delivery | `DellInc.DellDigitalDelivery` |
| Dell Mobile Connect | `DellInc.DellMobileConnect` |
| Dell Command Update | `DellInc.DellCommandUpdate` |
| Dell Optimizer | `DellInc.DellOptimizer` |
| Dell Update | `DellInc.DellUpdate` |
| Dell Partner Promo | `DellInc.PartnerPromo` |
| Dell Command Update (WinGet) | `Dell.CommandUpdate` |
| Dell Optimizer (WinGet) | `Dell.Optimizer` |

</details>

<details>
<summary><b>Lenovo (4 apps)</b></summary>

| App | Package ID |
|---|---|
| Lenovo Vantage | `E046963F.LenovoCompanion` |
| Lenovo Vantage Service | `LenovoCompanyLimited.LenovoVantageService` |
| Lenovo ID | `LenovoCompanyLimited.LenovoID` |
| Lenovo Now | `LenovoCompanyLimited.LenovoNow` |

</details>

<details>
<summary><b>Asus / ROG (6 apps)</b></summary>

| App | Package ID |
|---|---|
| MyASUS | `AsusCorporation.MyASUS` |
| MyASUS (alt) | `B9ECED6F.MyAsus` |
| ASUS System Control | `AsusCorporation.ASUSSystemControl` |
| ASUS Battery Health | `AsusCorporation.ASUSBatteryHealthCharging` |
| Armoury Crate | `ASUSTeK.ArmouryCrate` |
| Armoury Crate (WinGet) | `Asus.ArmouryCrate` |

</details>

<details>
<summary><b>Acer (4 apps)</b></summary>

| App | Package ID |
|---|---|
| Acer Portal | `AcerIncorporated.AcerPortal` |
| Acer Quick Access | `AcerIncorporated.QuickAccess` |
| Acer Care Center | `AcerIncorporated.AcerCare` |
| Acer Collection S | `AcerIncorporated.AcerCollectionS` |

</details>

**Limitations**: Removal is best-effort. Store/Appx packages are uninstalled directly; Win32 entries marked "(WinGet)" are uninstalled through WinGet and require WinGet to be installed. Win32 OEM apps that are not listed above (for example Dell SupportAssist Win32, Lenovo Vantage Win32, MyASUS Win32) are **not** removed by the script — use the vendor uninstaller for those. Removed Store apps can also be re-provisioned by Windows Update.

---

## Service Management

### SysMain (Superfetch)

**What it does**: Pre-loads frequently used applications into RAM to speed up launches.

**Why disable**: On systems with limited RAM (≤8GB), SysMain consumes 1-2GB keeping apps cached. This makes idle RAM usage appear very high.

**Impact of disabling**: First app launch after boot may be slightly slower. Overall system responsiveness often improves due to more free RAM.

```powershell
# Disable (immediately stops the SysMain service as well)
.\Win11Debloat.ps1 -DisableSysMain

# Undo (re-enable and starts the service immediately)
# Use the GUI and check the "Enable SysMain" undo option
```

### Windows Search Indexing

**What it does**: Continuously indexes files, emails, and apps for instant search results.

**Why disable**: Background indexing uses RAM (100-300MB) and disk I/O continuously, especially after installing new apps or copying files.

**Impact of disabling**: Start Menu search and File Explorer search may be slightly slower, as results are found on-demand instead of from a pre-built index.

```powershell
# Disable (immediately stops the WSearch service as well)
.\Win11Debloat.ps1 -DisableSearchIndexing
```

### Hibernation & Fast Startup

**What it does**: Saves RAM contents to disk (`hiberfile.sys`) for quick resume. Fast Startup uses a partial hibernate to speed up boot.

**Why disable**: `hiberfile.sys` consumes disk space equal to your total RAM (e.g., 16GB RAM = 16GB file). Also contributes to committed memory overhead.

**Impact of disabling**: Hibernate option in power menu disappears. Boot time may increase by a few seconds. Sleep still works normally.

```powershell
.\Win11Debloat.ps1 -DisableHibernation
```

> ⚠️ **Laptop users**: Only disable hibernation if you never use the hibernate function and your laptop lid close action is set to "Sleep" not "Hibernate".

---

## Privacy & Telemetry

### Enhanced Telemetry Blocking

The telemetry disabling now covers **13 scheduled tasks** (up from 8):

```powershell
.\Win11Debloat.ps1 -DisableTelemetry
```

This disables all of these Windows tasks:
1. Microsoft Compatibility Appraiser
2. Microsoft Compatibility Appraiser Exp
3. ProgramDataUpdater
4. StartupAppTask
5. MareBackup *(new)*
6. CEIP Consolidator
7. UsbCeip
8. DiskDiagnosticDataCollector
9. Autochk Proxy
10. Device Information *(new)*
11. Device User Information *(new)*
12. Windows Error Reporting QueueReporting *(new)*
13. Power Efficiency Diagnostics *(new)*

### Activity History

```powershell
.\Win11Debloat.ps1 -DisableActivityHistory
```

Disables Windows Timeline / Activity History which:
- Tracks apps and files you use
- Syncs activity data to Microsoft services
- Runs background data collection processes

---

## AI Features Control

```powershell
# Disable all AI features in one go
.\Win11Debloat.ps1 -DisableCopilot -DisableRecall -DisableClickToDo -DisableAISvcAutoStart -DisableEdgeAI -DisablePaintAI -DisableNotepadAI

# Or use -OptimizeRAM which includes the most impactful AI disables
.\Win11Debloat.ps1 -OptimizeRAM
```

---

## All New Parameters

| Parameter | Description | Category |
|---|---|---|
| `-DisableSysMain` | Disable SysMain/Superfetch service | RAM |
| `-DisableSearchIndexing` | Set Windows Search to manual start | RAM |
| `-DisableHibernation` | Disable hibernation + fast startup | Disk/RAM |
| `-DisableActivityHistory` | Disable Activity History/Timeline | Privacy/RAM |
| `-RemoveDellApps` | Remove 9 Dell OEM apps (7 Appx + 2 WinGet) | OEM |
| `-RemoveLenovoApps` | Remove 4 Lenovo OEM apps | OEM |
| `-RemoveAsusApps` | Remove 6 Asus/ROG OEM apps (5 Appx + 1 WinGet) | OEM |
| `-RemoveAcerApps` | Remove 4 Acer OEM apps | OEM |
| `-OptimizeRAM` | Apply all 9 RAM tweaks at once | Meta |

---

## Dry-Run & Safety

### Always Preview First

```powershell
# See exactly what will happen without making any changes
.\Win11Debloat.ps1 -WhatIf -OptimizeRAM

# Preview OEM removal
.\Win11Debloat.ps1 -WhatIf -RemoveDellApps -RemoveAsusApps
```

Output will show `[WhatIf]` lines for every action that would be taken.

### Create a Restore Point

```powershell
# Always recommended before first run
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

### Registry Backups

Win11Debloat **automatically creates registry backups** before applying changes. Backups are saved as timestamped JSON files in the `Backups/` folder. You can restore these via the GUI "Restore Backup" feature.

---

## Undo / Reverting Changes

### Via GUI
1. Launch `Win11Debloat.ps1` (no parameters)
2. In the GUI, tweaks that are currently applied will show as checked
3. Uncheck them and click Apply — the tool will undo the changes

### Via Registry Backup
1. Launch `Win11Debloat.ps1`
2. Use the "Restore Backup" option in the GUI
3. Select a previous backup file from the `Backups/` folder

### Manual Undo (individual features)
Undo `.reg` files are located in `Regfiles/Undo/`. You can double-click them to re-apply the default Windows settings:

| To Undo | Apply This File |
|---|---|
| DisableSysMain | `Regfiles/Undo/Enable_SysMain.reg` |
| DisableSearchIndexing | `Regfiles/Undo/Enable_Search_Indexing.reg` |
| DisableHibernation | `Regfiles/Undo/Enable_Hibernation.reg` |
| DisableActivityHistory | `Regfiles/Undo/Enable_Activity_History.reg` |

> **Note**: For app removal, uninstalled apps can be reinstalled from the Microsoft Store. OEM apps may need to be downloaded from the manufacturer's website.

---

## Troubleshooting

### "Execution policy" error
```powershell
Set-ExecutionPolicy Unrestricted -Scope Process -Force
```

### Script closes immediately
Use the Advanced method — run directly from PowerShell instead of `Run.bat`.

### High RAM after running -OptimizeRAM
Some changes, such as deleting `hiberfile.sys` (via `-DisableHibernation`), require a **reboot** to take effect. However, the script **immediately stops the SysMain and WSearch services** during execution, providing instant RAM relief even before a reboot.

**Always reboot after running the script to fully apply all settings.**

### OEM apps reappear after Windows Update
Some OEM apps may be re-provisioned by Windows Update. Run the OEM removal command again after major updates, or use Sysprep mode to prevent this:
```powershell
.\Win11Debloat.ps1 -Sysprep -RemoveDellApps -RemoveApps
```
