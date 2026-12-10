
# KAN-11 — Pengujian Penyimpanan Lokal SQLite

## Informasi Pengujian

- Tanggal: 10 Desember 2026
- Sprint: Sprint 1
- Penguji: Zhafira Zila Qonita
- Perangkat: Samsung Galaxy A32 (SM-A325F)
- Metode: Manual functional testing
- Versi aplikasi: 0.1.0

## Tujuan Pengujian

Memastikan penyimpanan lokal SQLite mendukung pencatatan, pembacaan, perubahan, dan penghapusan transaksi tanpa memerlukan koneksi internet.

## Hasil Pengujian

| ID | Skenario Pengujian | Hasil yang Diharapkan | Status |
|---|---|---|---|
| TC-01 | Menambah transaksi tanpa internet | Transaksi berhasil disimpan | PASS |
| TC-02 | Membuka riwayat transaksi offline | Data transaksi dapat ditampilkan | PASS |
| TC-03 | Menutup dan membuka kembali aplikasi | Data transaksi tetap tersimpan | PASS |
| TC-04 | Mengedit transaksi offline | Perubahan berhasil disimpan | PASS |
| TC-05 | Menghapus transaksi offline | Transaksi berhasil dihapus | PASS |

## Kesimpulan

Seluruh skenario pengujian manual berhasil dilalui.
Penyimpanan lokal SQLite dapat mendukung operasi CRUD
secara offline dan mempertahankan data setelah aplikasi
ditutup dan dibuka kembali.

Acceptance criteria KAN-11 telah terpenuhi.

## Issue Tracking

[Jira — KAN-11](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-11)
