# Jajanji

**Jajan, lalu janji mencatat.**

Jajanji adalah aplikasi Android untuk membantu pengguna mencatat dan memahami pengeluaran sehari-hari, baik melalui pembayaran tunai maupun digital. Aplikasi menggunakan pendekatan *offline-first*: pengguna dapat mencatat dan melihat pengeluaran tanpa registrasi akun atau koneksi internet.

Proyek ini dikembangkan untuk mata kuliah **Digital Entrepreneurship Product Development (DEPD)**, Program Studi Informatika, Universitas Ciputra Online.

## Fitur MVP

| Fitur | Keterangan |
| --- | --- |
| Onboarding dan personalisasi | Nama panggilan tanpa registrasi akun; preferensi tersimpan lokal. |
| Pencatatan pengeluaran | Nominal berformat Rupiah, kategori, catatan opsional, metode pembayaran dan tanggal; validasi input dan pembatasan tanggal mendatang. |
| Riwayat dan detail | Transaksi dikelompokkan berdasarkan tanggal, dapat dibuka, diedit dan dihapus dengan konfirmasi. |
| Beranda | Ringkasan total dan jumlah transaksi bulan berjalan serta maksimal lima transaksi terbaru. |
| Rekap pengeluaran | Ringkasan tunai/digital, nominal dan persentase per kategori, filter bulan/tahun serta empty state. |
| Pengaturan | Perubahan nama panggilan dan pengaturan pengingat pencatatan. |
| Pengingat harian | Notifikasi Android berdasarkan waktu yang diatur pengguna, dengan tindakan Catat Sekarang dan Nanti Saja. |
| Penyimpanan lokal | Transaksi dan preferensi disimpan di SQLite; fitur utama dapat digunakan tanpa internet. |

## Teknologi dan arsitektur

- Flutter dan Dart — pengembangan antarmuka dan logika aplikasi.
- MVVM (Model–View–ViewModel) — pemisahan tampilan, data dan logika aplikasi.
- Provider dan ChangeNotifier — pengelolaan state.
- SQLite (sqflite) — penyimpanan transaksi dan preferensi lokal.
- Repository Pattern dan Dependency Injection — abstraksi akses data untuk pemeliharaan dan pengujian.
- flutter_local_notifications, flutter_timezone dan timezone — pengingat harian lokal menggunakan waktu perangkat.

### Struktur proyek

```text
lib/
  core/          # Tema, format data dan formatter
  data/          # Konfigurasi database lokal
  models/        # Model data
  repositories/  # Kontrak dan implementasi akses data
  services/      # Penjadwalan notifikasi
  viewmodels/    # State dan logika aplikasi
  views/         # Halaman dan navigasi
  widgets/       # Komponen antarmuka yang digunakan kembali
  main.dart      # Entry point aplikasi
android/         # Konfigurasi platform Android
test/            # Unit test dan widget test
docs/            # Dokumentasi pengujian dan pengembangan
```

## Menjalankan dari source code

Prasyarat: Flutter SDK, Android SDK, JDK 17 yang kompatibel dengan konfigurasi Gradle proyek, Android Studio (opsional), dan perangkat Android atau emulator. Internet diperlukan untuk pengunduhan dependensi awal, bukan untuk penggunaan fitur utama aplikasi.

```bash
git clone https://github.com/zhafirazila/jajanji-depd.git
cd jajanji-depd
flutter pub get
flutter run
```

Di Android Studio, buka folder proyek, pilih perangkat Android, kemudian jalankan `lib/main.dart`.

## Build APK Android

```bash
flutter build apk --release
```

Hasil build: `build/app/outputs/flutter-apk/app-release.apk`.

APK dapat dipasang pada perangkat Android untuk demonstrasi. Build menggunakan konfigurasi penandatanganan proyek untuk keperluan akademik, bukan distribusi produksi melalui Google Play. Saat memperbarui aplikasi, pertahankan application ID dan tanda tangan yang sama agar data lokal tetap tersedia; hindari uninstall jika ingin mempertahankan data.

Untuk pengingat, izinkan notifikasi dan akses alarm/pengingat apabila diminta oleh Android. Ketersediaan dan ketepatan jadwal dapat dipengaruhi pengaturan izin dan kebijakan baterai perangkat. Data transaksi tersimpan lokal; penghapusan aplikasi atau data aplikasi dapat menghapus catatan.

## Pengujian

```bash
flutter analyze
flutter test
```

Hasil pengujian integrasi pada 16 Desember 2026 (KAN-21):

- Flutter Analyze: No issues found.
- Flutter Test: 23/23 PASS.
- Final integration and regression testing: 41/41 pemeriksaan PASS (39 pemeriksaan manual dan 2 pemeriksaan otomatis).
- APK release dibangun dan diuji pada Samsung SM-A325F; temuan pengingat pada release ditangani dengan mempertahankan resource ikon notifikasi.

Rincian pengujian tersedia pada [dokumentasi KAN-21](docs/KAN-21-testing.md) dan [dokumentasi release KAN-22](docs/KAN-22-testing.md). Hasil berlaku untuk skenario dan perangkat yang diuji.

## Pengelolaan pengembangan

Pengembangan menggunakan Scrum. Product Backlog dan Sprint Backlog dikelola melalui Jira. Git dan GitHub digunakan untuk mencatat perubahan dengan ID issue Jira pada pesan commit agar setiap pekerjaan dapat ditelusuri.

| Sprint | Periode | Fokus |
| --- | --- | --- |
| Sprint 1 | 10–13 Desember 2026 | Fondasi aplikasi, onboarding dan manajemen transaksi |
| Sprint 2 | 14–16 Desember 2026 | Beranda, rekap, pengaturan, pengingat, pengujian integrasi dan persiapan rilis |

[Riwayat commit GitHub](https://github.com/zhafirazila/jajanji-depd/commits/main/) · [Dokumentasi pengujian](docs/)

## Pengembang

**Zhafira Zila Qonita**  
Program Studi Informatika — Universitas Ciputra Online  
Digital Entrepreneurship Product Development · 2026
