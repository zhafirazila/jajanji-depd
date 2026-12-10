# Jajanji — source pengembangan 0.1.0

Aplikasi pencatatan pengeluaran Android offline-first. Fondasi MVVM menggunakan Provider/ChangeNotifier, repository dengan dependency injection, SQLite, dan widget yang dapat digunakan kembali. Aplikasi tidak membutuhkan server atau login.

## Cara menjalankan di Windows

Paket ini memuat source Dart, test, dan konfigurasi dependensi, bukan APK atau project Android yang sudah dibangun. Flutter SDK dan Android SDK harus tersedia. Ekstrak ZIP, masuk ke folder `jajanji_source`, kemudian jalankan `SETUP_WINDOWS.cmd` dari CMD. Script akan membuat folder project `jajanji` di sebelah folder source melalui `flutter create`, menyalin source, menjalankan pub get, formatter, analyzer, dan test. Jika folder target sudah ada, script berhenti agar tidak menimpa pekerjaan lama. Pastikan tidak menjalankan script dari dalam ZIP.

```cmd
flutter doctor
SETUP_WINDOWS.cmd
cd ..\jajanji
flutter devices
flutter run
```

Untuk memeriksa manual:

```cmd
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

## Struktur

- `models`: model immutable, enum kategori dan metode pembayaran.
- `data`: inisialisasi database SQLite dan tabel preferensi.
- `repositories`: kontrak dan implementasi penyimpanan.
- `viewmodels`: state, validasi, mutasi data, rekap.
- `views`: onboarding, shell/tab, form, dan detail.
- `widgets`: komponen visual reusable, warna mengikuti referensi HiFi.
- `test`: unit test dengan repository palsu; bukan pengujian SQLite Android.

## Status pengerjaan

Source awal mencakup KAN-10–19: fondasi, CRUD lokal, onboarding, form, detail/edit/hapus, Beranda dan rekap, pilihan bulan/tahun, nama panggilan. UI adalah implementasi awal yang mengacu pada HiFi (bukan reproduksi pixel-perfect). KAN-20 (pengingat Android), pengujian perangkat, build APK dan finalisasi masih belum selesai. Tidak ada data transaksi dummy. Tidak ada klaim sudah build atau lulus test: Flutter SDK tidak tersedia di lingkungan penulisan source ini.

## Pengujian manual yang perlu dilakukan

1. Install/run di Android; masukkan nama, tutup dan buka kembali; nama tetap tersimpan.
2. Tambah transaksi Rp18.000 kategori Makanan, Tunai, tanggal hari ini. Nominal nol, kategori kosong, atau metode kosong harus ditolak. Enter pada catatan tidak menyimpan.
3. Tutup dan buka kembali, dengan internet dimatikan. Transaksi harus tetap tersedia.
4. Buka detail dari Riwayat, edit Rp18.000 menjadi Rp22.000. Beranda dan Rekap harus ikut berubah. Batal hapus tidak mengubah data; konfirmasi hapus menghilangkan transaksi.
5. Pilih bulan tanpa transaksi: total Rp0, rincian kategori kosong.
6. Ubah nama dari Pengaturan; setelah simpan tetap kembali ke Pengaturan, bukan Welcome.
7. Uji ukuran layar, keyboard, error database, dan nominal panjang. Lanjutkan pengingat setelah alur inti stabil.

## Git

Setelah setup dan pemeriksaan berhasil, jalankan `git status`. Jika belum menjadi repository, `git init`. Buat commit berdasarkan pekerjaan aktual dan gunakan ID Jira. Jangan unggah database lokal, konfigurasi mesin, keystore, token atau rahasia. Contoh commit pertama: `KAN-10 chore: initialize MVVM architecture`. Paket ini belum di-push ke GitHub.
