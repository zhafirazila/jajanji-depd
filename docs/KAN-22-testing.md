# KAN-22 — Build Android & Release Smoke Testing

| Informasi | Keterangan |
| --- | --- |
| Proyek | Jajanji — Digital Entrepreneurship Product Development |
| Sprint | Sprint 2 |
| Task | REL-01 — Build Android & persiapan demo |
| Tanggal | 16 Desember 2026 |
| Penguji | Zhafira Zila Qonita |
| Perangkat | Samsung SM-A325F |
| Baseline sebelum perbaikan | `9be34ac` (KAN-21) |

## Tujuan

Memastikan APK release dapat dibangun, dipasang dan digunakan untuk demonstrasi, serta memverifikasi alur utama setelah pengujian integrasi KAN-21.

## Build dan instalasi awal

```powershell
flutter build apk --release
flutter install --release
```

| Pemeriksaan | Hasil |
| --- | --- |
| Build APK | Berhasil |
| Output APK | build/app/outputs/flutter-apk/app-release.apk |
| Ukuran APK awal | 50,3 MB |
| Durasi build awal | 208,3 detik |
| Instalasi pada Android | Berhasil; instalasi awal menghapus versi sebelumnya |
| Peringatan | flutter_timezone menggunakan Kotlin Gradle Plugin; tidak menghambat build saat ini |

## Release smoke testing

| No. | Skenario | Hasil awal |
|---:|---|---|
| 1 | Aplikasi dapat dibuka tanpa crash. | PASS |
| 2 | Tidak ada banner DEBUG. | PASS |
| 3 | Onboarding berfungsi jika muncul kembali. | PASS |
| 4 | Tambah pengeluaran berhasil. | PASS |
| 5 | Riwayat dan detail transaksi tampil. | PASS |
| 6 | Edit dan hapus transaksi berfungsi. | PASS |
| 7 | Total Beranda dan Rekap sesuai. | PASS |
| 8 | Pengaturan nama panggilan berfungsi. | PASS |
| 9 | Notifikasi pengingat muncul dan Catat Sekarang berfungsi. | Ditahan untuk investigasi |
| 10 | Aplikasi berfungsi tanpa internet. | PASS |
| 11 | Data tetap tersimpan setelah aplikasi dibuka ulang. | PASS |

Hasil awal: 10/11 PASS; pengingat belum dapat diverifikasi karena muncul pesan "Pengingat gagal diperbarui. Coba lagi." saat pengaturan disimpan.

## Temuan dan tindakan perbaikan

Pada instalasi awal, izin notifikasi ditemukan nonaktif. Setelah izin diberikan, pengingat masih gagal diperbarui. Pemeriksaan source menunjukkan ikon `ic_notification_jajanji` direferensikan melalui nama resource dalam layanan notifikasi, tetapi belum ada konfigurasi resource keep untuk build release.

Dugaan penyebab adalah penghapusan ikon notifikasi pada proses optimasi resource release. Perbaikan dilakukan dengan menambahkan file `android/app/src/main/res/raw/jajanji_keep.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources xmlns:tools="http://schemas.android.com/tools"
    tools:keep="@drawable/ic_notification_jajanji" />
```

Tidak diperlukan perubahan dependensi atau logika Dart. APK dibangun ulang dan dipasang melalui `adb install -r` untuk mempertahankan data aplikasi apabila identitas dan tanda tangan sesuai.

## Retesting

Setelah perbaikan, penguji melaporkan pengingat telah berfungsi kembali sesuai alur retesting. Temuan release ditangani; hasil kumulatif pemeriksaan smoke test adalah 11/11 PASS berdasarkan pengujian awal dan retesting terfokus pada pengingat.

Catatan: Dialog izin notifikasi saat instalasi baru belum diverifikasi ulang secara terpisah setelah perbaikan. Tidak dilakukan pengulangan seluruh 41 skenario integrasi pada APK setelah penambahan konfigurasi resource.

## Dokumentasi teknis dan persiapan demo

- Source code dan dokumentasi: https://github.com/zhafirazila/jajanji-depd.
- README menjelaskan fitur aktual, teknologi, struktur proyek, langkah menjalankan, build Android dan hasil pengujian.
- APK dan source code disiapkan terpisah untuk demonstrasi akademik.
- Warning kompatibilitas Kotlin dicatat sebagai risiko pemeliharaan mendatang dan tidak menghambat release yang diuji.

## Kesimpulan

APK release berhasil dibangun dan pengujian smoke test pada perangkat Android telah dilakukan. Temuan pengingat diselesaikan melalui konfigurasi resource keep. Hasil ini berlaku pada perangkat serta skenario yang diuji dan tidak merupakan klaim kompatibilitas seluruh perangkat Android.
