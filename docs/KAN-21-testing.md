# KAN-21 — Final Integration & Regression Testing

| Informasi | Keterangan |
|---|---|
| Proyek | Jajanji — Digital Entrepreneurship Product Development |
| Sprint | Sprint 2 |
| Task | QA-01 — Pengujian integrasi & perbaikan temuan |
| Tanggal pengujian | 16 Desember 2026 |
| Penguji | Zhafira Zila Qonita |
| Lingkungan | Android, Flutter, SQLite lokal |
| Baseline | `b75384b` (KAN-20) |
| Repository | https://github.com/zhafirazila/jajanji-depd |

## Tujuan dan metode

Memverifikasi integrasi fitur Sprint 1 dan Sprint 2 pada perangkat Android melalui pengujian alur penggunaan, regresi, persistensi data, operasi offline, analisis statis dan pengujian otomatis. Hasil manual dicatat berdasarkan pengujian pada perangkat oleh penguji.

## Hasil pengujian

### A. Onboarding dan penyimpanan

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 1 | Aplikasi terbuka tanpa crash. | PASS |
| 2 | Nama panggilan dan transaksi sebelumnya tetap tersimpan. | PASS |
| 3 | Aplikasi langsung masuk Beranda tanpa mengulang onboarding. | PASS |

### B. Pencatatan pengeluaran

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 4 | Form tambah pengeluaran dapat dibuka. | PASS |
| 5 | Format nominal Rupiah otomatis berfungsi. | PASS |
| 6 | Nominal kosong dan Rp0 ditolak. | PASS |
| 7 | Validasi kategori dan metode pembayaran berfungsi. | PASS |
| 8 | Tanggal mendatang tidak dapat dipilih. | PASS |
| 9 | Menekan Enter pada catatan tidak otomatis menyimpan transaksi. | PASS |
| 10 | Transaksi berhasil disimpan tanpa duplikasi. | PASS |
| 11 | Halaman Berhasil Dicatat dan kedua tombol navigasinya berfungsi. | PASS |

### C. Riwayat, edit dan hapus

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 12 | Transaksi baru muncul pada Riwayat. | PASS |
| 13 | Pengelompokan tanggal dan urutan transaksi sesuai. | PASS |
| 14 | Detail menampilkan informasi yang benar. | PASS |
| 15 | Edit transaksi berhasil tanpa duplikasi. | PASS |
| 16 | Membatalkan edit tidak mengubah data. | PASS |
| 17 | Membatalkan hapus mempertahankan transaksi. | PASS |
| 18 | Mengonfirmasi hapus hanya menghapus transaksi yang dipilih. | PASS |

### D. Integrasi Beranda dan Rekap

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 19 | Total Beranda sesuai data transaksi bulan berjalan. | PASS |
| 20 | Jumlah transaksi dan lima transaksi terbaru sesuai. | PASS |
| 21 | Total Tunai dan Digital sesuai total Rekap. | PASS |
| 22 | Nominal dan persentase kategori sesuai perhitungan. | PASS |
| 23 | Total Beranda dan Rekap diperbarui setelah tambah, edit dan hapus. | PASS |
| 24 | Filter bulan dan tahun berfungsi. | PASS |
| 25 | Periode mendatang tidak dapat dipilih. | PASS |
| 26 | Periode kosong menampilkan Rp0 dan empty state tanpa error. | PASS |

### E. Pengaturan dan notifikasi

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 27 | Perubahan nama panggilan memperbarui sapaan Beranda. | PASS |
| 28 | Nama terbaru tetap tersimpan setelah aplikasi dibuka ulang. | PASS |
| 29 | Pengingat dapat diaktifkan, diatur waktunya dan dinonaktifkan. | PASS |
| 30 | Notifikasi muncul sesuai jadwal. | PASS |
| 31 | Catat Sekarang membuka form tambah pengeluaran. | PASS |
| 32 | Nanti Saja menutup notifikasi tanpa membuka aplikasi. | PASS |
| 33 | Pengingat nonaktif tidak memunculkan notifikasi. | PASS |

### F. Offline dan stabilitas

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 34 | Tambah, edit dan hapus transaksi berfungsi tanpa internet. | PASS |
| 35 | Beranda, Riwayat dan Rekap dapat diakses tanpa internet. | PASS |
| 36 | Data tetap tersimpan setelah aplikasi ditutup dan dibuka kembali. | PASS |
| 37 | Tampilan responsif pada ukuran font berbeda. | PASS |
| 38 | Tidak ditemukan crash atau layout overflow. | PASS |
| 39 | Data asli tetap aman setelah seluruh pengujian. | PASS |

### G. Pengujian otomatis

| No. | Skenario dan hasil yang diverifikasi | Status |
|---:|---|---|
| 40 | Flutter Analyze — No issues found. | PASS |
| 41 | Flutter Test — 23/23 PASS. | PASS |

## Ringkasan

| Kelompok | Total | PASS | FAIL |
|---|---:|---:|---:|
| A. Onboarding dan penyimpanan | 3 | 3 | 0 |
| B. Pencatatan pengeluaran | 8 | 8 | 0 |
| C. Riwayat, edit dan hapus | 7 | 7 | 0 |
| D. Integrasi Beranda dan Rekap | 8 | 8 | 0 |
| E. Pengaturan dan notifikasi | 7 | 7 | 0 |
| F. Offline dan stabilitas | 6 | 6 | 0 |
| G. Pengujian otomatis | 2 | 2 | 0 |
| **Total** | **41** | **41** | **0** |

- Pemeriksaan manual: 39/39 PASS.
- Analisis statis: tidak ditemukan masalah.
- Pengujian otomatis: 23/23 PASS.
- Belum diuji: 0 dari 41 pemeriksaan.
- Tingkat kelulusan: 100% untuk skenario yang diuji.

## Bukti pengujian otomatis

```text
flutter analyze
No issues found! (ran in 6.8s)

flutter test
00:08 +15: .../test/pengingat_test.dart: izin ditolak tidak menyimpan status aktif
Instance of 'IzinPengingatException'
00:11 +23: All tests passed!
```

Pesan `IzinPengingatException` merupakan keluaran pada skenario penolakan izin pengingat; hasil akhir pengujian tetap lulus. Path lokal pada kutipan disingkat.

## Temuan dan kesimpulan

Tidak terdapat kegagalan atau temuan yang membutuhkan perubahan kode dalam skenario yang diuji. Alur pencatatan, pengelolaan transaksi, rekap, pengaturan dan notifikasi berjalan terintegrasi; data tetap tersimpan secara lokal. Kriteria penerimaan KAN-21 terpenuhi berdasarkan hasil pengujian tersebut. Aplikasi siap dilanjutkan ke KAN-22 (build Android dan persiapan demo). Hasil ini berlaku untuk skenario dan lingkungan yang diuji, bukan jaminan bebas masalah pada seluruh perangkat Android.
