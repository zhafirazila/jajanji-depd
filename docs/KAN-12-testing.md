# KAN-12 — Pencatatan dan Validasi Pengeluaran

## Implementasi

- Format rupiah otomatis pada input tambah dan edit; nilai disimpan sebagai integer.
- Validasi nominal, kategori, dan metode ditampilkan dekat kolom terkait (A05).
- Konfirmasi transaksi baru menggunakan layar A06, dengan ringkasan transaksi dan navigasi ke Riwayat atau Beranda.
- Form tetap mengikuti MVVM dan menggunakan repository SQLite yang tersedia.
- Pengujian otomatis tambahan terdapat pada `test/kan12_form_test.dart`.

## Hasil pengujian awal

Pengujian awal 11 Desember 2026: 19/19 skenario manual dilaporkan PASS oleh penguji. Temuan tambahan: kalender masih mengizinkan tanggal masa depan. Perbaikan batas tanggal dan validasi ViewModel telah diterapkan. Pengujian ulang pada 11 Desember 2026 menghasilkan 11 PASS dan 1 NOT TESTED dari 12 skenario manual tambahan.

| ID | Skenario | Hasil yang diharapkan | Hasil aktual |
|---|---|---|---|
| TC-01 | Ketik 50000, edit angka dan hapus di dekat titik | 50.000; pengeditan dapat dilakukan | PASS sebelum perbaikan tanggal |
| TC-02 | Simpan dengan nominal kosong | Pesan dekat input: Masukkan nominal pengeluaran. | PASS sebelum perbaikan tanggal |
| TC-03 | Simpan nominal 0 | Pesan dekat input: Masukkan nominal lebih dari Rp0. | PASS sebelum perbaikan tanggal |
| TC-04 | Kategori/metode belum dipilih | Pesan muncul dekat masing-masing pilihan | PASS sebelum perbaikan tanggal |
| TC-05 | Tekan Enter pada Catatan | Keyboard ditutup, data belum tersimpan | PASS sebelum perbaikan tanggal |
| TC-06 | Simpan transaksi valid | A06 menampilkan nominal, kategori, metode, tanggal dan catatan | PASS sebelum perbaikan tanggal |
| TC-07 | Pilih Lihat Riwayat | Tab Riwayat aktif; transaksi baru muncul satu kali | PASS sebelum perbaikan tanggal |
| TC-08 | Simpan transaksi baru dan pilih Kembali ke Beranda | Tab Beranda aktif | PASS sebelum perbaikan tanggal |
| TC-09 | Tekan tombol kembali perangkat dari A06 | Kembali ke Beranda tanpa membuka form yang sudah disimpan | PASS sebelum perbaikan tanggal |
| TC-10 | Edit transaksi yang telah ada | Nominal berformat ribuan; kembali ke Detail, tidak menambah transaksi baru | PASS sebelum perbaikan tanggal |
| TC-11 | Flutter Analyze dan Flutter Test | Tidak ada isu analisis; seluruh test lulus | PASS sebelum perbaikan tanggal |

## Temuan tambahan dan pengujian ulang

| ID | Skenario | Hasil yang diharapkan | Hasil aktual |
|---|---|---|---|
| TC-12 | Pilih tanggal besok atau setelahnya | Tanggal dinonaktifkan pada kalender | PASS |
| TC-13 | Pilih hari ini atau tanggal sebelumnya | Tanggal dapat dipilih dan transaksi disimpan | PASS |
| TC-14 | Edit transaksi lama yang terlanjur bertanggal masa depan (jika ada) | Kalender terbuka tanpa error; Simpan ditolak hingga tanggal diperbaiki | NOT TESTED — skenario data lama bertanggal masa depan belum diuji |
| TC-15 | Flutter Analyze dan Flutter Test setelah perbaikan | Tidak ada isu; semua test lulus | PASS — No issues found; 11/11 test lulus |

## Rincian retesting tanggal (11 Desember 2026)

| ID | Skenario | Hasil aktual |
|---|---|---|
| RT-01 | Tanggal otomatis terisi hari ini | PASS |
| RT-02 | Tanggal hari ini dapat dipilih | PASS |
| RT-03 | Tanggal kemarin dapat dipilih | PASS |
| RT-04 | Tanggal besok tidak dapat dipilih | PASS |
| RT-05 | Bulan dan tahun mendatang tidak dapat dipilih | PASS |
| RT-06 | Transaksi bertanggal hari ini berhasil disimpan | PASS |
| RT-07 | Transaksi bertanggal sebelumnya berhasil disimpan | PASS |
| RT-08 | Tanggal pada halaman konfirmasi sesuai input | PASS |
| RT-09 | Tanggal pada Riwayat sesuai input | PASS |
| RT-10 | Data transaksi sebelumnya tetap aman | PASS |
| RT-11 | Edit tanggal transaksi tetap berfungsi | PASS |
| RT-12 | Perbaikan transaksi lama bertanggal masa depan | NOT TESTED |

## Kesimpulan

- Pengujian manual awal: 19/19 PASS, dengan temuan tambahan berupa izin memilih tanggal masa depan.
- Retesting tanggal: 11/12 PASS, 1 NOT TESTED, 0 FAIL pada skenario retesting yang dijalankan.
- Total pelaksanaan skenario manual awal dan tambahan: 30 PASS, 1 NOT TESTED (31 skenario tercatat).
- Flutter Analyze setelah perbaikan: No issues found.
- Flutter Test setelah perbaikan: 11/11 PASS.
- Perangkat pengujian: Samsung SM-A325F (Android).
- Sumber hasil: laporan penguji dan bukti terminal pada 11 Desember 2026.
- Fungsi utama memenuhi kriteria penerimaan yang diuji. Skenario pemulihan data lama bertanggal masa depan belum terverifikasi secara manual.

## Pelacakan pekerjaan

[Jira — KAN-12](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-12)

Acuan desain: Final High-Fidelity Design Jajanji DEPD, A04–A06 dan A09.
