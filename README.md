# Jajanji

**Jajan, lalu janji mencatat.**

Jajanji adalah aplikasi Android untuk membantu pengguna mencatat dan memahami pengeluaran sehari-hari, baik melalui pembayaran tunai maupun digital. Aplikasi dirancang dengan pendekatan *offline-first*, sehingga pengguna dapat mencatat pengeluaran tanpa registrasi akun maupun koneksi internet.

Proyek ini dikembangkan sebagai bagian dari mata kuliah **Digital Entrepreneurship Product Development (DEPD)**, Program Studi Informatika, Universitas Ciputra Online.

## Fitur aplikasi

| Fitur | Status pengembangan |
| --- | --- |
| Onboarding dan personalisasi nama panggilan tanpa akun | Implementasi awal |
| Pencatatan pengeluaran berdasarkan nominal, kategori, catatan, metode pembayaran, dan tanggal | Implementasi awal |
| Riwayat, detail, edit, dan hapus transaksi | Implementasi awal |
| Penyimpanan data lokal menggunakan SQLite | Implementasi awal |
| Beranda dan rekap pengeluaran berdasarkan kategori dan metode pembayaran | Implementasi awal |
| Pemilihan periode bulan dan tahun | Implementasi awal |
| Pengingat pencatatan harian | Direncanakan |

## Teknologi dan arsitektur

- **Flutter & Dart** — pengembangan aplikasi Android.
- **MVVM (Model–View–ViewModel)** — pemisahan tampilan, data, dan logika aplikasi.
- **Provider & ChangeNotifier** — pengelolaan state dan pembaruan antarmuka.
- **SQLite (sqflite)** — penyimpanan transaksi dan preferensi secara lokal.
- **Repository Pattern & Dependency Injection** — abstraksi akses data untuk mendukung pemeliharaan dan pengujian kode.

### Struktur proyek

```text
lib/
├── core/          # Tema dan format data
├── data/          # Konfigurasi database lokal
├── models/        # Model transaksi
├── repositories/  # Kontrak dan implementasi akses data
├── viewmodels/    # State dan logika aplikasi
├── views/         # Halaman dan navigasi
├── widgets/       # Komponen antarmuka reusable
└── main.dart      # Entry point aplikasi
test/              # Unit test
```

## Menjalankan aplikasi

Pastikan Flutter SDK, Android SDK, serta emulator atau perangkat Android telah tersedia.

```bash
git clone https://github.com/zhafirazila/jajanji-depd.git
cd jajanji-depd
flutter pub get
flutter run
```

Untuk menjalankan melalui Android Studio, buka folder proyek, pilih perangkat Android, lalu jalankan `lib/main.dart`.

## Pengujian

```bash
flutter analyze
flutter test
```

Pengujian awal mencakup model transaksi, validasi formulir, operasi CRUD dan rekap melalui *fake repository*, serta format rupiah. Pada pemeriksaan awal tanggal 10 Desember 2026, analyzer tidak menemukan masalah dan keempat unit test lulus. Aplikasi juga telah dijalankan pada tablet dan ponsel Android untuk evaluasi awal antarmuka. Pengujian integrasi SQLite dan penyempurnaan kesesuaian antarmuka dengan desain high-fidelity masih berlangsung.

## Pengelolaan pengembangan

Pengembangan menggunakan Scrum dengan Product Backlog dan Sprint Backlog yang dikelola melalui Jira. Riwayat perubahan kode didokumentasikan melalui Git dan GitHub, dengan ID issue Jira pada pesan commit untuk mendukung keterlacakan pekerjaan.

| Sprint | Periode | Fokus |
| --- | --- | --- |
| Sprint 1 | 10–13 Desember 2026 | Fondasi aplikasi dan manajemen transaksi |
| Sprint 2 | 14–16 Desember 2026 | Rekap, pengingat, pengujian, dan persiapan rilis |

## Pengembang

**Zhafira Zila Qonita**  
Program Studi Informatika — Universitas Ciputra Online  
Digital Entrepreneurship Product Development · 2026
