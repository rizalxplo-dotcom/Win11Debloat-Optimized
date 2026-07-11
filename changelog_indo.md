# Catatan Perubahan (Changelog)

Semua perubahan penting pada Win11Debloat didokumentasikan di file ini.

---

## [2026.06.24-mod] — 11 Juli 2026

### 🆕 Fitur Baru

#### Optimasi RAM & Service
- **`-DisableSysMain`** — Menonaktifkan service SysMain (Superfetch) yang memuat aplikasi ke RAM secara otomatis. Bisa menghemat **1-2GB** RAM idle. Sangat efektif untuk PC dengan RAM ≤8GB. *Sekarang service yang sedang berjalan langsung dihentikan secara instan.*
- **`-DisableSearchIndexing`** — Mengubah service Windows Search (WSearch) ke startup manual. Mengurangi penggunaan RAM dan disk I/O di latar belakang. Pencarian tetap berfungsi secara on-demand. *Sekarang service yang sedang berjalan langsung dihentikan secara instan.*
- **`-DisableHibernation`** — Menonaktifkan hibernasi dan fast startup (HiberbootEnabled). Menghapus file `hiberfile.sys` yang menghabiskan ruang disk sebesar total RAM.
- **`-DisableActivityHistory`** — Menonaktifkan Windows Activity History (Timeline). Menghentikan pengumpulan dan upload data penggunaan aplikasi/file di latar belakang.
- **`-OptimizeRAM`** — **Switch satu-perintah** yang mengaktifkan semua optimasi RAM sekaligus:
  - `DisableAISvcAutoStart`, `DisableRecall`, `DisableCopilot`, `DisableWidgets`
  - `DisableTelemetry`, `DisableDeliveryOptimization`
  - `DisableSysMain`, `DisableSearchIndexing`, `DisableActivityHistory`
  *(Semua service yang berjalan akan langsung dimatikan seketika untuk kelegaan RAM langsung.)*

#### Penghapusan Aplikasi OEM Multi-Brand
- **`-RemoveDellApps`** — Menghapus 7 aplikasi OEM Dell (SupportAssist, CommandUpdate, Optimizer, Update, DigitalDelivery, MobileConnect, PartnerPromo)
- **`-RemoveLenovoApps`** — Menghapus 4 aplikasi OEM Lenovo (Vantage/Companion, VantageService, LenovoID, LenovoNow)
- **`-RemoveAsusApps`** — Menghapus 5 aplikasi Asus/ROG (MyASUS ×2, SystemControl, BatteryHealthCharging, ArmouryCrate)
- **`-RemoveAcerApps`** — Menghapus 4 aplikasi Acer (Portal, QuickAccess, AcerCare, CollectionS)

---

### 📋 Katalog Aplikasi yang Diperluas

**15 entri aplikasi OEM baru** ditambahkan ke `Config/Apps.json`:

| Merek | Aplikasi Baru |
|---|---|
| Dell | DellCommandUpdate, DellOptimizer, DellUpdate, PartnerPromo |
| Lenovo | LenovoID, LenovoNow |
| Asus | MyASUS, MyASUS (alt), ASUSSystemControl, ASUSBatteryHealthCharging, ArmouryCrate |
| Acer | AcerPortal, QuickAccess, AcerCare, AcerCollectionS |

**5 preset baru per-brand** — tersedia di jendela pemilihan aplikasi GUI:
- HP OEM apps (20 aplikasi)
- Dell OEM apps (7 aplikasi)
- Lenovo OEM apps (4 aplikasi)
- Asus OEM apps (5 aplikasi)
- Acer OEM apps (4 aplikasi)
- Preset gabungan "OEM software" diperluas mencakup semua 40 aplikasi OEM dari 5 brand

---

### 🔧 Peningkatan Telemetri

**Scheduled task telemetri diperluas dari 8 → 13.** Lima task tambahan sekarang dinonaktifkan:

| Nama Task | Path Task |
|---|---|
| MareBackup | `\Microsoft\Windows\Application Experience\` |
| Device | `\Microsoft\Windows\Device Information\` |
| Device User | `\Microsoft\Windows\Device Information\` |
| QueueReporting | `\Microsoft\Windows\Windows Error Reporting\` |
| AnalyzeSystem | `\Microsoft\Windows\Power Efficiency Diagnostics\` |

---

### 📄 File Registry Baru

| File | Fungsi |
|---|---|
| `Disable_SysMain.reg` | Service Start=Disabled untuk SysMain |
| `Disable_Search_Indexing.reg` | Service Start=Manual untuk WSearch |
| `Disable_Hibernation.reg` | HibernateEnabled=0, HiberbootEnabled=0 |
| `Disable_Activity_History.reg` | Policy: nonaktifkan ActivityFeed, PublishUserActivities, UploadUserActivities |
| `Undo/Enable_SysMain.reg` | Kembalikan SysMain ke Automatic |
| `Undo/Enable_Search_Indexing.reg` | Kembalikan WSearch ke Automatic |
| `Undo/Enable_Hibernation.reg` | Kembalikan Hibernasi + Fast Startup |
| `Undo/Enable_Activity_History.reg` | Kembalikan Activity History |

---

### 🆕 File Baru

| File | Deskripsi |
|---|---|
| `Scripts/Helpers/ApplyRAMOptimizePreset.ps1` | Helper `Invoke-RAMOptimizePreset` untuk meta-switch `-OptimizeRAM` |
| `CHANGELOG.md` / `changelog_indo.md` | File catatan perubahan |
| `HOWTO.md` / `howto_indo.md` | Panduan cara penggunaan |

---

### 🔧 File yang Dimodifikasi

| File | Perubahan |
|---|---|
| `Win11Debloat.ps1` | +9 parameter baru, dot-source helper, logika ekspansi OptimizeRAM |
| `Config/Features.json` | +8 entri fitur baru (99 → 107 total) |
| `Config/Apps.json` | +15 entri app OEM baru (140 → 155), Preset 2 → 7 |
| `Scripts/Features/InvokeChanges.ps1` | +4 switch case penghapusan OEM (Dell, Lenovo, Asus, Acer) |
| `Scripts/Features/TelemetryScheduledTasks.ps1` | Daftar task 8 → 13 entri |
