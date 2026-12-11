# Win11Debloat-Optimized (Bahasa Indonesia)

[![GitHub Repo](https://img.shields.io/badge/GitHub-Win11Debloat--Optimized-181717?style=for-the-badge&logo=github)](https://github.com/rizalxplo-dotcom/Win11Debloat-Optimized)
[![Laporkan Bug](https://img.shields.io/badge/Laporkan-Bug-red?style=for-the-badge&logo=github)](https://github.com/rizalxplo-dotcom/Win11Debloat-Optimized/issues)

> [!NOTE]
> Repositori ini adalah fork modifikasi dan optimasi kustom dari script asli **Win11Debloat** yang dibuat oleh **[Raphire](https://github.com/Raphire)**. Seluruh kredit untuk basis kode fondasi dan arsitekturnya sepenuhnya milik proyek asli: **[Raphire/Win11Debloat](https://github.com/Raphire/Win11Debloat)**.
>
> Modifikasi/fork ini dikelola oleh **betmenXsec** dengan fokus optimasi khusus untuk memaksimalkan pemulihan RAM idle, menonaktifkan service telemetri tingkat lanjut, dan memperluas pembersihan aplikasi OEM ke berbagai merek PC (Dell, Lenovo, Asus, Acer).

Win11Debloat adalah script PowerShell ringan dan mudah digunakan yang memungkinkan kamu dengan cepat membersihkan dan mengkustomisasi pengalaman Windows. Tidak perlu instalasi! Kamu bisa menggunakannya untuk menghapus aplikasi bawaan, menonaktifkan telemetri, menghilangkan elemen antarmuka yang mengganggu, **mengoptimasi penggunaan RAM**, dan banyak lagi. Silakan merujuk ke proyek asli untuk perilaku default dan pembaruan dari hulu.

---

## Penggunaan

> ⚠️ **Peringatan**: Script ini dibuat dengan hati-hati agar tidak merusak fungsi OS secara tidak sengaja, tapi gunakan dengan resiko sendiri!

### Cara Cepat

```powershell
# Buka PowerShell (tidak perlu admin, script akan meminta elevasi), lalu jalankan:
& ([scriptblock]::Create((irm "https://raw.githubusercontent.com/rizalxplo-dotcom/Win11Debloat-Optimized/main/Scripts/Get.ps1")))
```

### Cara Manual

1. [Download versi terbaru](https://github.com/rizalxplo-dotcom/Win11Debloat-Optimized/archive/refs/heads/main.zip) dan ekstrak file .ZIP
2. Buka PowerShell sebagai Administrator
3. Jalankan:
```powershell
Set-ExecutionPolicy Unrestricted -Scope Process -Force
.\Win11Debloat.ps1
```

### Cara Kilat Optimasi RAM

```powershell
# Satu perintah untuk semua optimasi RAM (hemat 1,5-4GB)
.\Win11Debloat.ps1 -OptimizeRAM -CreateRestorePoint
```

---

## Fitur

### 🚀 Optimasi RAM & Service (BARU!)

- **`-OptimizeRAM`**: Switch satu-perintah untuk semua tweak penghemat RAM sekaligus (hemat 1,5-4GB RAM idle).
- Nonaktifkan SysMain (Superfetch) — menghentikan preloading aplikasi ke RAM.
- Nonaktifkan Windows Search Indexing — mengurangi penggunaan RAM dan disk I/O latar belakang.
- Nonaktifkan Hibernasi & Fast Startup — membebaskan ruang disk sebesar ukuran RAM.
- Nonaktifkan Windows Activity History (Timeline) — menghentikan pengumpulan data latar belakang.

### 🗑️ Penghapusan Aplikasi

- Hapus berbagai macam aplikasi bawaan Windows.
- **Hapus bloatware OEM per brand**: Dell (`-RemoveDellApps`), HP (`-RemoveHPApps`), Lenovo (`-RemoveLenovoApps`), Asus/ROG (`-RemoveAsusApps`), Acer (`-RemoveAcerApps`). Best-effort: paket Store/Appx dihapus otomatis, ditambah aplikasi Win32 tertentu yang tersedia lewat WinGet; aplikasi OEM Win32 lainnya mungkin perlu di-uninstall manual lewat uninstaller vendor.

### 🔒 Privasi & Konten yang Disarankan

- Nonaktifkan telemetri, data diagnostik, riwayat aktivitas, pelacakan peluncuran app & iklan tertarget. (Sekarang mencakup **13 scheduled task**, naik dari 8)
- Nonaktifkan tips, trik, saran & iklan di seluruh Windows.
- Nonaktifkan layanan lokasi Windows & akses lokasi aplikasi.
- Nonaktifkan Find My Device.
- Nonaktifkan 'Windows Spotlight' dan tips di lock screen.
- Nonaktifkan iklan, saran dan feed MSN di Microsoft Edge.
- Sembunyikan iklan Microsoft 365 di halaman 'Home' Settings.
- Nonaktifkan Windows Activity History (Timeline).

### 🤖 Fitur AI

- Nonaktifkan & hapus Microsoft Copilot.
- Nonaktifkan Windows Recall.
- Nonaktifkan Click to Do, alat analisis teks & gambar AI.
- Cegah service AI (WSAIFabricSvc) dari start otomatis.
- Nonaktifkan fitur AI di Edge, Paint, dan Notepad.

### ⚙️ Sistem

- Nonaktifkan Drag Tray untuk berbagi & memindahkan file.
- Kembalikan context menu gaya Windows 10 klasik.
- Matikan Enhance Pointer Precision (akselerasi mouse).
- Nonaktifkan pintasan keyboard Sticky Keys.
- Nonaktifkan Storage Sense.
- Nonaktifkan Fast Startup untuk memastikan shutdown penuh.
- Nonaktifkan enkripsi BitLocker otomatis.
- Nonaktifkan konektivitas jaringan saat Modern Standby.

### 🔄 Windows Update

- Cegah Windows mendapat update segera setelah tersedia.
- Cegah restart otomatis setelah update saat masih login.
- Nonaktifkan berbagi update dengan PC lain (Delivery Optimization).

### 🎨 Tampilan

- Aktifkan mode gelap untuk sistem dan aplikasi.
- Nonaktifkan efek transparansi.
- Nonaktifkan animasi dan efek visual.

### 📱 Start Menu & Pencarian

- Hapus atau ganti semua app yang di-pin dari start menu.
- Sembunyikan bagian recommended di start menu.
- Nonaktifkan Bing web search & integrasi Copilot di pencarian Windows.
- Nonaktifkan saran app Microsoft Store di pencarian.
- Nonaktifkan riwayat pencarian lokal.

### 📌 Taskbar

- Sejajarkan ikon taskbar ke kiri.
- Ubah atau sembunyikan ikon/kotak pencarian di taskbar.
- Sembunyikan tombol Task View.
- Nonaktifkan widgets di taskbar & lock screen.
- Aktifkan opsi 'End Task' di menu klik kanan taskbar.

### 📁 File Explorer

- Ubah lokasi default yang dibuka File Explorer.
- Tampilkan ekstensi file untuk tipe yang diketahui.
- Tampilkan file, folder, dan drive tersembunyi.
- Sembunyikan folder 3D Objects, Music, atau OneDrive.
- Ubah posisi atau visibilitas huruf drive.

### 🎮 Gaming

- Nonaktifkan integrasi Xbox Game Bar & perekaman game/layar.
- Nonaktifkan bloat di browser Brave (AI, Crypto, News, dll.)

### 🧩 Fitur Windows Opsional

- Aktifkan Windows Sandbox.
- Aktifkan Windows Subsystem for Linux (WSL).

---

## Referensi Parameter Baru

| Parameter | Deskripsi | Kategori |
|---|---|---|
| `-DisableSysMain` | Nonaktifkan service SysMain/Superfetch | RAM |
| `-DisableSearchIndexing` | Ubah Windows Search ke manual | RAM |
| `-DisableHibernation` | Nonaktifkan hibernasi + fast startup | Disk/RAM |
| `-DisableActivityHistory` | Nonaktifkan Activity History/Timeline | Privasi/RAM |
| `-RemoveDellApps` | Hapus 9 app OEM Dell (7 Appx + 2 WinGet) | OEM |
| `-RemoveLenovoApps` | Hapus 4 app OEM Lenovo | OEM |
| `-RemoveAsusApps` | Hapus 6 app OEM Asus/ROG (5 Appx + 1 WinGet) | OEM |
| `-RemoveAcerApps` | Hapus 4 app OEM Acer | OEM |
| `-OptimizeRAM` | Terapkan semua 9 tweak RAM sekaligus | Meta |

---

## Dokumentasi

- **[howto_indo.md](howto_indo.md)** — Panduan lengkap cara penggunaan (Bahasa Indonesia)
- **[changelog_indo.md](changelog_indo.md)** — Catatan perubahan lengkap (Bahasa Indonesia)
- **[HOWTO.md](HOWTO.md)** — Full how-to guide (English)
- **[CHANGELOG.md](CHANGELOG.md)** — Full changelog (English)

## Lisensi

Win11Debloat dilisensikan di bawah lisensi MIT. Lihat file LICENSE untuk informasi lebih lanjut.
