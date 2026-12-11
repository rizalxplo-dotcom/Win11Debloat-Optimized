# Changelog

All notable changes to Win11Debloat are documented in this file.

---

## [2026.06.24-mod] — 2026-07-11

### 🆕 New Features

#### RAM & Service Optimization
- **`-DisableSysMain`** — Disables the SysMain (Superfetch) service that preloads apps into RAM. Can free **1-2GB** of idle RAM. Especially effective on PCs with ≤8GB RAM. *Now immediately stops the running service.*
- **`-DisableSearchIndexing`** — Sets the Windows Search (WSearch) indexing service to manual startup. Reduces background RAM and disk I/O. Search still works on-demand. *Now immediately stops the running service.*
- **`-DisableHibernation`** — Disables hibernation and fast startup (HiberbootEnabled). Removes `hiberfile.sys` which consumes disk space equal to your total RAM size.
- **`-DisableActivityHistory`** — Disables Windows Activity History (Timeline). Stops background collection and upload of app/file usage data.
- **`-OptimizeRAM`** — **One-command convenience switch** that enables all RAM-targeted optimizations at once:
  - `DisableAISvcAutoStart`, `DisableRecall`, `DisableCopilot`, `DisableWidgets`
  - `DisableTelemetry`, `DisableDeliveryOptimization`
  - `DisableSysMain`, `DisableSearchIndexing`, `DisableActivityHistory`
  *(All running services are stopped immediately for instant RAM relief.)*

#### Multi-Brand OEM App Removal
- **`-RemoveDellApps`** — Removes 9 Dell OEM apps (SupportAssist, CommandUpdate, Optimizer, Update, DigitalDelivery, MobileConnect, PartnerPromo + WinGet package IDs for CommandUpdate and Optimizer)
- **`-RemoveLenovoApps`** — Removes 4 Lenovo OEM apps (Vantage/Companion, VantageService, LenovoID, LenovoNow)
- **`-RemoveAsusApps`** — Removes 6 Asus/ROG apps (MyASUS ×2, SystemControl, BatteryHealthCharging, ArmouryCrate + WinGet package ID for Armoury Crate)
- **`-RemoveAcerApps`** — Removes 4 Acer apps (Portal, QuickAccess, AcerCare, CollectionS)

---

### 📋 Expanded App Catalog

**18 new OEM app entries** added to `Config/Apps.json`:

| Brand | New Apps |
|---|---|
| Dell | DellCommandUpdate, DellOptimizer, DellUpdate, PartnerPromo, CommandUpdate WinGet, Optimizer WinGet |
| Lenovo | LenovoID, LenovoNow |
| Asus | MyASUS, MyASUS (alt), ASUSSystemControl, ASUSBatteryHealthCharging, ArmouryCrate, ArmouryCrate WinGet |
| Acer | AcerPortal, QuickAccess, AcerCare, AcerCollectionS |

**5 new per-brand presets** added — available in the GUI app selection window:
- HP OEM apps (20 apps)
- Dell OEM apps (9 apps)
- Lenovo OEM apps (4 apps)
- Asus OEM apps (6 apps)
- Acer OEM apps (4 apps)
- Combined "OEM software" preset expanded to include all 43 OEM apps across all 5 brands

---

### 🔧 Telemetry Improvements

**Telemetry scheduled tasks expanded from 8 → 13.** Five additional tasks now disabled:

| Task Name | Task Path |
|---|---|
| MareBackup | `\Microsoft\Windows\Application Experience\` |
| Device | `\Microsoft\Windows\Device Information\` |
| Device User | `\Microsoft\Windows\Device Information\` |
| QueueReporting | `\Microsoft\Windows\Windows Error Reporting\` |
| AnalyzeSystem | `\Microsoft\Windows\Power Efficiency Diagnostics\` |

---

### 📄 New Registry Files

| File | Purpose |
|---|---|
| `Disable_SysMain.reg` | Service Start=Disabled for SysMain |
| `Disable_Search_Indexing.reg` | Service Start=Manual for WSearch |
| `Disable_Hibernation.reg` | HibernateEnabled=0, HiberbootEnabled=0 |
| `Disable_Activity_History.reg` | Policy: disable ActivityFeed, PublishUserActivities, UploadUserActivities |
| `Undo/Enable_SysMain.reg` | Restore SysMain to Automatic |
| `Undo/Enable_Search_Indexing.reg` | Restore WSearch to Automatic |
| `Undo/Enable_Hibernation.reg` | Restore Hibernation + Fast Startup |
| `Undo/Enable_Activity_History.reg` | Restore Activity History |

---

### 🆕 New Files

| File | Description |
|---|---|
| `Scripts/Helpers/ApplyRAMOptimizePreset.ps1` | `Invoke-RAMOptimizePreset` helper for the `-OptimizeRAM` meta-switch |
| `CHANGELOG.md` | This file |
| `HOWTO.md` | Detailed how-to guide for all features |

---

### 🔧 Modified Files

| File | Changes |
|---|---|
| `Win11Debloat.ps1` | +9 new parameters, dot-source for helper, OptimizeRAM expansion logic |
| `Config/Features.json` | +8 new feature entries (99 → 107 total) |
| `Config/Apps.json` | +18 new OEM app entries (140 → 158), Presets 2 → 7 |
| `Scripts/Features/InvokeChanges.ps1` | +4 OEM removal switch cases (Dell, Lenovo, Asus, Acer) |
| `Scripts/Features/TelemetryScheduledTasks.ps1` | Task list 8 → 13 entries |

---

### 🐛 Fixed

- **Quick install now works** — The one-line `irm` command pointed at the raw

  `Win11Debloat.ps1`, which cannot resolve `$PSScriptRoot` when executed as a
  scriptblock. It now downloads and launches `Scripts/Get.ps1` instead.
- **`Get.ps1` / `Get-Dev.ps1`** now download this fork
  (`rizalxplo-dotcom/Win11Debloat-Optimized`) instead of upstream Raphire, and
  their parameter blocks include all 9 new switches/sets.
- **`-DisableHibernation`** now actually runs `powercfg /hibernate off`, so
  `hiberfile.sys` is deleted immediately; undo runs `powercfg /hibernate on`.
- **OEM removal** now supports WinGet-based Win32 packages for Dell
  (`Dell.CommandUpdate`, `Dell.Optimizer`) and Asus (`Asus.ArmouryCrate`),
  wired through `InvokeChanges.ps1`, `Apps.json`, and the brand presets.
- **Docs URLs** fixed back to the real repository (`rizalxplo-dotcom`), release
  badge replaced with a repo badge (no releases yet), discussions link replaced
  with issues (discussions disabled).
- **`.gitignore`** restored `LastUsedSettings.json` and `Logs/` entries.
