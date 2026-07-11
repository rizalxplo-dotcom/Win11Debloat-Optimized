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
- **`-RemoveDellApps`** — Removes 7 Dell OEM apps (SupportAssist, CommandUpdate, Optimizer, Update, DigitalDelivery, MobileConnect, PartnerPromo)
- **`-RemoveLenovoApps`** — Removes 4 Lenovo OEM apps (Vantage/Companion, VantageService, LenovoID, LenovoNow)
- **`-RemoveAsusApps`** — Removes 5 Asus/ROG apps (MyASUS ×2, SystemControl, BatteryHealthCharging, ArmouryCrate)
- **`-RemoveAcerApps`** — Removes 4 Acer apps (Portal, QuickAccess, AcerCare, CollectionS)

---

### 📋 Expanded App Catalog

**15 new OEM app entries** added to `Config/Apps.json`:

| Brand | New Apps |
|---|---|
| Dell | DellCommandUpdate, DellOptimizer, DellUpdate, PartnerPromo |
| Lenovo | LenovoID, LenovoNow |
| Asus | MyASUS, MyASUS (alt), ASUSSystemControl, ASUSBatteryHealthCharging, ArmouryCrate |
| Acer | AcerPortal, QuickAccess, AcerCare, AcerCollectionS |

**5 new per-brand presets** added — available in the GUI app selection window:
- HP OEM apps (20 apps)
- Dell OEM apps (7 apps)
- Lenovo OEM apps (4 apps)
- Asus OEM apps (5 apps)
- Acer OEM apps (4 apps)
- Combined "OEM software" preset expanded to include all 40 OEM apps across all 5 brands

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
| `Config/Apps.json` | +15 new OEM app entries (140 → 155), Presets 2 → 7 |
| `Scripts/Features/InvokeChanges.ps1` | +4 OEM removal switch cases (Dell, Lenovo, Asus, Acer) |
| `Scripts/Features/TelemetryScheduledTasks.ps1` | Task list 8 → 13 entries |
