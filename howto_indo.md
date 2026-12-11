# Win11Debloat — Panduan Penggunaan (Bahasa Indonesia)

Panduan lengkap untuk semua fitur Win11Debloat, termasuk optimasi RAM, manajemen service, dan penghapusan bloatware OEM multi-brand.

---

## Daftar Isi

- [Memulai](#memulai)
- [Optimasi RAM](#optimasi-ram)
- [Penghapusan Bloatware OEM](#penghapusan-bloatware-oem)
- [Manajemen Service](#manajemen-service)
- [Privasi & Telemetri](#privasi--telemetri)
- [Kontrol Fitur AI](#kontrol-fitur-ai)
- [Semua Parameter Baru](#semua-parameter-baru)
- [Dry-Run & Keamanan](#dry-run--keamanan)
- [Membatalkan Perubahan (Undo)](#membatalkan-perubahan-undo)
- [Pemecahan Masalah](#pemecahan-masalah)

---

## Memulai

### Prasyarat
- Windows 10 atau Windows 11
- Hak akses Administrator (script akan meminta elevasi jika diperlukan)
- PowerShell 5.1 atau lebih baru (sudah termasuk di Windows)

### Menjalankan Script

```powershell
# Cara 1: Klik kanan Run.bat → Run as administrator

# Cara 2: Lewat PowerShell (direkomendasikan untuk pakai parameter)
Set-ExecutionPolicy Unrestricted -Scope Process -Force
.\Win11Debloat.ps1

# Cara 3: Dengan parameter spesifik
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

---

## Optimasi RAM

### Masalahnya

Instalasi baru Windows 11 sering mengkonsumsi **6GB+ RAM saat idle** karena:
- SysMain (Superfetch) memuat aplikasi ke memori lebih awal
- Service Windows Search Indexing berjalan terus-menerus
- Service AI (Copilot, Recall, WSAIFabricSvc) mengkonsumsi RAM di latar belakang
- Widgets menjalankan engine Chromium penuh (WebView2)
- Task telemetri dan diagnostik

### Solusi Cepat: Satu Perintah

```powershell
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

Satu perintah ini **otomatis menerapkan semua 9 tweak penghemat RAM**:

| Tweak yang Diterapkan | Perkiraan Penghematan RAM |
|---|---|
| Nonaktifkan SysMain (Superfetch) | 1-2 GB |
| Nonaktifkan Windows Search Indexing | 100-300 MB |
| Nonaktifkan AI Service Auto-Start | 200-400 MB |
| Nonaktifkan Windows Recall | 200-500 MB |
| Nonaktifkan Copilot | 100-200 MB |
| Hapus Widgets (WebView2) | 150-300 MB |
| Nonaktifkan Task Telemetri | 50-100 MB |
| Nonaktifkan Delivery Optimization | 50-100 MB |
| Nonaktifkan Activity History | 20-50 MB |
| **Total Potensi Penghematan** | **~1,5-4 GB** |

### Tweak RAM Individual

Jika kamu ingin kontrol lebih, pakai parameter individual:

```powershell
# Nonaktifkan SysMain saja (dampak terbesar)
.\Win11Debloat.ps1 -DisableSysMain

# Nonaktifkan search indexing (pencarian tetap berfungsi, hanya tidak di-index lebih dulu)
.\Win11Debloat.ps1 -DisableSearchIndexing

# Nonaktifkan hibernasi (membebaskan ruang disk sebesar ukuran RAM)
.\Win11Debloat.ps1 -DisableHibernation

# Nonaktifkan Activity History (menghentikan pengumpulan data latar belakang)
.\Win11Debloat.ps1 -DisableActivityHistory

# Kombinasi beberapa tweak
.\Win11Debloat.ps1 -DisableSysMain -DisableSearchIndexing -DisableActivityHistory
```

> **Catatan**: `-DisableHibernation` **tidak** termasuk dalam `-OptimizeRAM` karena pengguna laptop mungkin bergantung pada hibernate. Tambahkan manual jika kamu tidak menggunakan hibernate/sleep.

---

## Penghapusan Bloatware OEM

Win11Debloat sekarang mendukung **5 merek PC utama** untuk penghapusan software OEM.

> **Catatan**: Paket Store/Appx dihapus otomatis. Aplikasi OEM Win32 tertentu dihapus lewat WinGet jika tersedia (`Dell.CommandUpdate`, `Dell.Optimizer`, `Asus.ArmouryCrate`); aplikasi OEM Win32 lainnya tidak disentuh dan mungkin perlu di-uninstall manual lewat uninstaller vendor. Lihat batasan lengkap di bawah.

### Per Merek

```powershell
# HP (20 app: SupportAssist, AIExperienceCenter, JumpStarts, dll.)
.\Win11Debloat.ps1 -RemoveHPApps

# Dell (7 app Store + 2 app Win32: SupportAssist, CommandUpdate, Optimizer, PartnerPromo, dll.)
.\Win11Debloat.ps1 -RemoveDellApps

# Lenovo (4 app: Vantage, VantageService, LenovoID, LenovoNow)
.\Win11Debloat.ps1 -RemoveLenovoApps

# Asus / ROG (5 app Store + 1 app Win32: MyASUS, SystemControl, BatteryHealth, ArmouryCrate)
.\Win11Debloat.ps1 -RemoveAsusApps

# Acer (4 app: Portal, QuickAccess, AcerCare, CollectionS)
.\Win11Debloat.ps1 -RemoveAcerApps
```

### Hapus Semua Brand Sekaligus

```powershell
.\Win11Debloat.ps1 -RemoveHPApps -RemoveDellApps -RemoveLenovoApps -RemoveAsusApps -RemoveAcerApps
```

### Daftar Aplikasi Per Brand

<details>
<summary><b>Dell (9 aplikasi)</b></summary>

| Aplikasi | Package ID |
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
<summary><b>Lenovo (4 aplikasi)</b></summary>

| Aplikasi | Package ID |
|---|---|
| Lenovo Vantage | `E046963F.LenovoCompanion` |
| Lenovo Vantage Service | `LenovoCompanyLimited.LenovoVantageService` |
| Lenovo ID | `LenovoCompanyLimited.LenovoID` |
| Lenovo Now | `LenovoCompanyLimited.LenovoNow` |

</details>

<details>
<summary><b>Asus / ROG (6 aplikasi)</b></summary>

| Aplikasi | Package ID |
|---|---|
| MyASUS | `AsusCorporation.MyASUS` |
| MyASUS (alt) | `B9ECED6F.MyAsus` |
| ASUS System Control | `AsusCorporation.ASUSSystemControl` |
| ASUS Battery Health | `AsusCorporation.ASUSBatteryHealthCharging` |
| Armoury Crate | `ASUSTeK.ArmouryCrate` |
| Armoury Crate (WinGet) | `Asus.ArmouryCrate` |

</details>

<details>
<summary><b>Acer (4 aplikasi)</b></summary>

| Aplikasi | Package ID |
|---|---|
| Acer Portal | `AcerIncorporated.AcerPortal` |
| Acer Quick Access | `AcerIncorporated.QuickAccess` |
| Acer Care Center | `AcerIncorporated.AcerCare` |
| Acer Collection S | `AcerIncorporated.AcerCollectionS` |

</details>

**Batasan**: Penghapusan bersifat best-effort. Paket Store/Appx di-uninstall langsung; entri Win32 bertanda "(WinGet)" di-uninstall lewat WinGet dan membutuhkan WinGet terpasang. Aplikasi OEM Win32 yang tidak ada di daftar (misalnya Dell SupportAssist Win32, Lenovo Vantage Win32, MyASUS Win32) **tidak** dihapus oleh script — gunakan uninstaller vendor. Aplikasi Store yang dihapus juga bisa dipulihkan kembali oleh Windows Update.

---

## Manajemen Service

### SysMain (Superfetch)

**Apa fungsinya**: Memuat aplikasi yang sering digunakan ke RAM untuk mempercepat pembukaan.

**Kenapa dinonaktifkan**: Di sistem dengan RAM terbatas (≤8GB), SysMain mengkonsumsi 1-2GB untuk menyimpan cache aplikasi. Ini membuat penggunaan RAM idle terlihat sangat tinggi.

**Dampak menonaktifkan**: Pembukaan pertama aplikasi setelah boot mungkin sedikit lebih lambat. Responsifitas sistem secara keseluruhan sering membaik karena RAM lebih banyak tersedia.

```powershell
# Nonaktifkan (seketika menghentikan service SysMain juga)
.\Win11Debloat.ps1 -DisableSysMain
```

### Windows Search Indexing

**Apa fungsinya**: Mengindex file, email, dan aplikasi secara terus-menerus untuk hasil pencarian instan.

**Kenapa dinonaktifkan**: Indexing latar belakang menggunakan RAM (100-300MB) dan disk I/O terus-menerus, terutama setelah menginstall aplikasi baru atau menyalin file.

**Dampak menonaktifkan**: Pencarian Start Menu dan File Explorer mungkin sedikit lebih lambat, karena hasil ditemukan secara on-demand bukan dari index yang sudah dibuat.

```powershell
# Nonaktifkan (seketika menghentikan service WSearch juga)
.\Win11Debloat.ps1 -DisableSearchIndexing
```

### Hibernasi & Fast Startup

**Apa fungsinya**: Menyimpan isi RAM ke disk (`hiberfile.sys`) untuk resume cepat. Fast Startup menggunakan hibernasi parsial untuk mempercepat boot.

**Kenapa dinonaktifkan**: `hiberfile.sys` mengkonsumsi ruang disk sebesar total RAM kamu (misalnya, RAM 16GB = file 16GB). Juga berkontribusi pada overhead committed memory.

**Dampak menonaktifkan**: Opsi Hibernate di menu power hilang. Waktu boot mungkin bertambah beberapa detik. Sleep tetap berfungsi normal.

```powershell
.\Win11Debloat.ps1 -DisableHibernation
```

> ⚠️ **Pengguna Laptop**: Hanya nonaktifkan hibernasi jika kamu tidak pernah menggunakan fungsi hibernate dan aksi tutup lid laptop diatur ke "Sleep" bukan "Hibernate".

---

## Privasi & Telemetri

### Pemblokiran Telemetri yang Ditingkatkan

Penonaktifan telemetri sekarang mencakup **13 scheduled task** (naik dari 8):

```powershell
.\Win11Debloat.ps1 -DisableTelemetry
```

Task-task Windows yang dinonaktifkan:
1. Microsoft Compatibility Appraiser
2. Microsoft Compatibility Appraiser Exp
3. ProgramDataUpdater
4. StartupAppTask
5. MareBackup *(baru)*
6. CEIP Consolidator
7. UsbCeip
8. DiskDiagnosticDataCollector
9. Autochk Proxy
10. Device Information *(baru)*
11. Device User Information *(baru)*
12. Windows Error Reporting QueueReporting *(baru)*
13. Power Efficiency Diagnostics *(baru)*

### Activity History

```powershell
.\Win11Debloat.ps1 -DisableActivityHistory
```

Menonaktifkan Windows Timeline / Activity History yang:
- Melacak aplikasi dan file yang kamu gunakan
- Menyinkronkan data aktivitas ke layanan Microsoft
- Menjalankan proses pengumpulan data di latar belakang

---

## Kontrol Fitur AI

```powershell
# Nonaktifkan semua fitur AI sekaligus
.\Win11Debloat.ps1 -DisableCopilot -DisableRecall -DisableClickToDo -DisableAISvcAutoStart -DisableEdgeAI -DisablePaintAI -DisableNotepadAI

# Atau pakai -OptimizeRAM yang sudah termasuk disable AI paling berdampak
.\Win11Debloat.ps1 -OptimizeRAM
```

---

## Semua Parameter Baru

| Parameter | Deskripsi | Kategori |
|---|---|---|
| `-DisableSysMain` | Nonaktifkan service SysMain/Superfetch | RAM |
| `-DisableSearchIndexing` | Ubah Windows Search ke startup manual | RAM |
| `-DisableHibernation` | Nonaktifkan hibernasi + fast startup | Disk/RAM |
| `-DisableActivityHistory` | Nonaktifkan Activity History/Timeline | Privasi/RAM |
| `-RemoveDellApps` | Hapus 9 aplikasi OEM Dell (7 Appx + 2 WinGet) | OEM |
| `-RemoveLenovoApps` | Hapus 4 aplikasi OEM Lenovo | OEM |
| `-RemoveAsusApps` | Hapus 6 aplikasi OEM Asus/ROG (5 Appx + 1 WinGet) | OEM |
| `-RemoveAcerApps` | Hapus 4 aplikasi OEM Acer | OEM |
| `-OptimizeRAM` | Terapkan semua 9 tweak RAM sekaligus | Meta |

---

## Dry-Run & Keamanan

### Selalu Preview Dulu

```powershell
# Lihat apa yang akan terjadi tanpa membuat perubahan apapun
.\Win11Debloat.ps1 -WhatIf -OptimizeRAM

# Preview penghapusan OEM
.\Win11Debloat.ps1 -WhatIf -RemoveDellApps -RemoveAsusApps
```

Output akan menampilkan baris `[WhatIf]` untuk setiap aksi yang akan diambil.

### Buat Restore Point

```powershell
# Selalu direkomendasikan sebelum menjalankan pertama kali
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

### Backup Registry

Win11Debloat **otomatis membuat backup registry** sebelum menerapkan perubahan. Backup disimpan sebagai file JSON bertimestamp di folder `Backups/`. Kamu bisa memulihkannya lewat fitur GUI "Restore Backup".

---

## Membatalkan Perubahan (Undo)

### Lewat GUI
1. Jalankan `Win11Debloat.ps1` (tanpa parameter)
2. Di GUI, tweak yang sudah diterapkan akan tercentang
3. Hapus centang dan klik Apply — tool akan membatalkan perubahan

### Lewat Backup Registry
1. Jalankan `Win11Debloat.ps1`
2. Gunakan opsi "Restore Backup" di GUI
3. Pilih file backup sebelumnya dari folder `Backups/`

### Undo Manual (fitur individual)
File undo `.reg` terletak di `Regfiles/Undo/`. Kamu bisa double-click untuk mengembalikan pengaturan default Windows:

| Yang Dibatalkan | Terapkan File Ini |
|---|---|
| DisableSysMain | `Regfiles/Undo/Enable_SysMain.reg` |
| DisableSearchIndexing | `Regfiles/Undo/Enable_Search_Indexing.reg` |
| DisableHibernation | `Regfiles/Undo/Enable_Hibernation.reg` |
| DisableActivityHistory | `Regfiles/Undo/Enable_Activity_History.reg` |

> **Catatan**: Untuk penghapusan aplikasi, app yang sudah diuninstall bisa diinstall ulang dari Microsoft Store. Aplikasi OEM mungkin perlu diunduh dari website produsen.

---

## Pemecahan Masalah

### Error "Execution policy"
```powershell
Set-ExecutionPolicy Unrestricted -Scope Process -Force
```

### Script langsung tertutup
Gunakan metode Advanced — jalankan langsung dari PowerShell, bukan dari `Run.bat`.

### RAM masih tinggi setelah menjalankan -OptimizeRAM
Beberapa perubahan, seperti menghapus file `hiberfile.sys` (lewat `-DisableHibernation`), membutuhkan **restart** untuk berlaku sepenuhnya. Namun, script **seketika mematikan service SysMain dan WSearch** saat eksekusi berlangsung, sehingga RAM langsung lega seketika bahkan sebelum komputer di-restart.

**Selalu restart komputer setelah menjalankan script untuk menerapkan semua pengaturan secara penuh.**

### Aplikasi OEM muncul kembali setelah Windows Update
Beberapa aplikasi OEM mungkin di-provisioning ulang oleh Windows Update. Jalankan perintah penghapusan OEM lagi setelah update besar, atau gunakan mode Sysprep untuk mencegah ini:
```powershell
.\Win11Debloat.ps1 -Sysprep -RemoveDellApps -RemoveApps
```

### RAM idle masih di atas 4GB setelah semua tweak
Hal-hal ini **tidak dicakup** oleh Win11Debloat dan perlu diatur secara manual:
1. **Cek startup programs** — Task Manager → tab Startup → nonaktifkan yang tidak perlu
2. **Cek installed programs** — software third-party yang berjalan di latar belakang (antivirus, cloud sync, dll.)
3. **Sesuaikan page file** — Settings → System → About → Advanced system settings → Performance → Virtual Memory
4. **Cek browser** — Chrome/Edge dengan banyak tab mengkonsumsi banyak RAM
