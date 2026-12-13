# Sprint 1 — Final Regression Testing

Proyek Jajanji — Digital Entrepreneurship Product Development (DEPD)

Sprint 1: 10–13 Desember 2026 | Evaluasi: 13 Desember 2026 | Proyek individu: Zhafira Zila Qonita

## Metode dan cakupan

Pengujian fungsional pada perangkat Android setelah integrasi perubahan Sprint 1, dilengkapi analyzer dan pengujian otomatis. Hasil berikut berdasarkan laporan aktual pengembang, bukan pengujian independen. Pengujian dilakukan terhadap fitur inti dan regresi dialog/periode.

## Onboarding dan data lokal

| ID | Skenario | Hasil |
| --- | --- | --- |
| RG-01 | Aplikasi dapat dibuka tanpa crash. | PASS |
| RG-02 | Nama panggilan tetap tersimpan dan tampil di Beranda. | PASS |
| RG-03 | Transaksi sebelumnya tetap tersedia. | PASS |
| RG-04 | Aplikasi langsung masuk Beranda tanpa mengulang onboarding. | PASS |

## Pencatatan pengeluaran

| ID | Skenario | Hasil |
| --- | --- | --- |
| RG-05 | Form tambah pengeluaran dapat dibuka. | PASS |
| RG-06 | Format nominal Rupiah otomatis berfungsi. | PASS |
| RG-07 | Validasi nominal, kategori, dan pembayaran berfungsi. | PASS |
| RG-08 | Tanggal mendatang tidak dapat dipilih. | PASS |
| RG-09 | Transaksi berhasil disimpan dan membuka halaman konfirmasi. | PASS |
| RG-10 | Navigasi dari halaman konfirmasi berfungsi. | PASS |

## Riwayat, edit, dan hapus

| ID | Skenario | Hasil |
| --- | --- | --- |
| RG-11 | Transaksi terbaru muncul di Riwayat. | PASS |
| RG-12 | Pengelompokan tanggal sesuai. | PASS |
| RG-13 | Detail transaksi menampilkan data yang benar. | PASS |
| RG-14 | Edit transaksi berhasil tanpa duplikasi. | PASS |
| RG-15 | Batal edit tidak mengubah data. | PASS |
| RG-16 | Dialog konfirmasi hapus berfungsi. | PASS |
| RG-17 | Batal hapus mempertahankan transaksi. | PASS |
| RG-18 | Hapus transaksi berhasil tanpa memengaruhi transaksi lain. | PASS |

## Integrasi dan stabilitas

| ID | Skenario | Hasil |
| --- | --- | --- |
| RG-19 | Total Beranda sesuai setelah tambah, edit, dan hapus. | PASS |
| RG-20 | Filter Rekap tidak mengizinkan periode mendatang. | PASS |
| RG-21 | Ketiga dialog terbaru tampil konsisten. | PASS |
| RG-22 | Fitur utama berfungsi tanpa internet. | PASS |
| RG-23 | Data tetap tersimpan setelah aplikasi dibuka ulang. | PASS |
| RG-24 | Flutter Analyze — No issues found. | PASS |
| RG-25 | Flutter Test — 17/17 PASS. | PASS |

## Rekap

| Indikator | Hasil |
| --- | --- |
| Pemeriksaan manual | 23/23 PASS |
| Pemeriksaan hasil analyzer dan test | 2/2 PASS |
| Total checklist | 25/25 PASS |
| FAIL / belum diuji | 0 / 0 |
| Flutter Analyze | No issues found |
| Flutter Test | 17/17 PASS |

Angka 17 test otomatis tidak dijumlahkan lagi sebagai skenario checklist. Satu skenario koreksi transaksi lama bertanggal masa depan pada KAN-12 sebelumnya tidak relevan (N/A); tidak diklaim telah diuji.

## Kesimpulan

Alur inti Sprint 1 lulus regression testing yang dilaporkan. Tidak ada kegagalan tersisa pada cakupan ini. Pengujian lengkap fitur rekap, pengingat, dan build rilis tetap menjadi cakupan Sprint 2.
