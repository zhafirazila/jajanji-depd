# KAN-14 — Pengujian Riwayat dan Detail Transaksi

## 1. Identitas pekerjaan

| Atribut | Keterangan |
| --- | --- |
| Project | Jajanji — Digital Entrepreneurship Product Development (DEPD) |
| Backlog | KAN-14 / US-02a — Riwayat & detail transaksi |
| Sprint | Sprint 1 — Day 3 |
| Tanggal pengujian | 12 Desember 2026 |
| Prioritas | P0 (MVP wajib) |
| Metode | Pengujian manual fungsional dan verifikasi tampilan pada perangkat Android |

## 2. Acceptance criteria

- Riwayat menampilkan data lokal terbaru, nominal, dan metode pembayaran.
- Transaksi dikelompokkan berdasarkan tanggal.
- Membuka item transaksi menampilkan detail yang benar.
- Kondisi kosong (empty state) tersedia.

## 3. Lingkup dan pendekatan

Fitur riwayat dan detail telah tersedia pada source code awal. Pengujian dilakukan untuk memverifikasi fungsi yang ada, kesesuaian tampilan dengan Final HiFi berdasarkan konfirmasi pengembang, dan integrasi dengan alur pencatatan pengeluaran. Tidak ditemukan kebutuhan perubahan source code dalam lingkup KAN-14 berdasarkan hasil pengujian yang dilaporkan. Fitur edit dan hapus merupakan lingkup KAN-29.

Pengujian kondisi kosong dilakukan menggunakan database sementara. Setelah pengujian, database asli dikembalikan dan data transaksi sebelumnya dipastikan tetap tersedia berdasarkan konfirmasi pengembang.

## 4. Hasil initial testing

| ID | Skenario pengujian | Hasil akhir |
| --- | --- | --- |
| RT-01 | Tab Riwayat dapat dibuka dari navigasi bawah. | PASS |
| RT-02 | Seluruh transaksi yang sudah disimpan tampil. | PASS |
| RT-03 | Transaksi terbaru berada di bagian atas. | PASS |
| RT-04 | Transaksi dikelompokkan berdasarkan tanggal. | PASS |
| RT-05 | Tanggal pengelompokan sesuai tanggal transaksi. | PASS |
| RT-06 | Nama kategori dan ikon sesuai transaksi. | PASS |
| RT-07 | Nominal ditampilkan dengan format Rupiah yang benar. | PASS |
| RT-08 | Metode pembayaran Tunai/Digital tampil dengan benar. | PASS |
| RT-09 | Menekan item transaksi membuka halaman Detail. | PASS |
| RT-10 | Nominal pada Detail sesuai data asli. | PASS |
| RT-11 | Kategori pada Detail sesuai data asli. | PASS |
| RT-12 | Metode pembayaran pada Detail sesuai data asli. | PASS |
| RT-13 | Tanggal dan waktu pada Detail sesuai data asli. | PASS |
| RT-14 | Catatan pengeluaran ditampilkan dengan benar. | PASS |
| RT-15 | Transaksi tanpa catatan tidak menyebabkan error. | PASS |
| RT-16 | Tombol kembali dari Detail berfungsi. | PASS |
| RT-17 | Transaksi baru langsung muncul pada Riwayat. | PASS |
| RT-18 | Riwayat dan Detail dapat diakses tanpa internet. | PASS |
| RT-19 | Tampilan tidak terpotong saat ukuran font HP diubah. | PASS |

Catatan: RT-06 semula belum diuji, kemudian diverifikasi PASS pada pengujian tambahan. Hasil awal 18 PASS dan 1 belum diuji; hasil akhir 19/19 PASS.

## 5. Additional testing

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| RT-06 | Nama kategori dan ikon pada Riwayat sesuai transaksi (melengkapi pengujian awal). | PASS |
| RT-20 | Riwayat kosong menampilkan pesan belum ada transaksi. | PASS |
| RT-21 | Riwayat kosong tidak menyebabkan error. | PASS |
| RT-22 | Setelah transaksi pertama disimpan, empty state berubah menjadi daftar transaksi. | PASS |
| RT-23 | Database asli dikembalikan setelah pengujian. | PASS |
| RT-24 | Data transaksi sebelumnya tetap aman. | PASS |

## 6. Rekapitulasi

| Indikator | Hasil |
| --- | --- |
| Initial testing (hasil akhir) | 19/19 PASS |
| Additional testing | 6/6 PASS (termasuk RT-06) |
| Total skenario unik | 24 |
| PASS | 24 |
| FAIL | 0 |
| Belum diuji | 0 |
| Keberhasilan pengujian manual | 100% |
| Flutter Analyze dan Flutter Test khusus finalisasi KAN-14 | Belum dikonfirmasi pada saat dokumentasi ini disusun |

RT-06 hanya dihitung satu kali dalam total skenario unik. Hasil di atas berasal dari laporan pengujian manual pengembang. Kesesuaian visual dikonfirmasi oleh pengembang; tidak ada klaim pemeriksaan screenshot secara independen.

## 7. Kesimpulan

Seluruh acceptance criteria KAN-14 terpenuhi berdasarkan hasil pengujian manual yang dilaporkan. Tidak ditemukan kegagalan pada 24 skenario unik. Fitur yang telah tersedia dapat dipertahankan tanpa modifikasi source code khusus KAN-14. Finalisasi backlog dilakukan setelah pengecekan akhir kode, commit dokumentasi, push, dan pencatatan evidence pada Jira.
