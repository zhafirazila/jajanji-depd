# KAN-16 — Pengujian Beranda dan Ringkasan Pengeluaran

## 1. Identitas pekerjaan

| Atribut | Keterangan |
| --- | --- |
| Project | Jajanji — Digital Entrepreneurship Product Development |
| Backlog | KAN-16 / US-03a |
| Sprint | Sprint 2 — Day 1 |
| Tanggal pengujian | 14 Desember 2026 |
| Prioritas | P0 (MVP wajib) |
| Metode | Pengujian manual pada perangkat Android dan verifikasi otomatis |

## 2. Acceptance criteria

- Total pengeluaran bulan berjalan dan lima transaksi terbaru dihitung dari data SQLite.
- Empty state tampil ketika belum ada transaksi.

## 3. Initial testing

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| BR-01 | Nama panggilan pengguna tampil dengan benar. | PASS |
| BR-02 | Avatar atau inisial pengguna sesuai nama panggilan. | PASS |
| BR-03 | Judul total pengeluaran bulan berjalan tampil dengan benar. | PASS |
| BR-04 | Nominal menggunakan format Rupiah yang benar. | PASS |
| BR-05 | Jumlah transaksi bulan berjalan sesuai data. | PASS |
| BR-06 | Tombol Tambah Pengeluaran terlihat jelas dan berfungsi. | PASS |
| BR-07 | Total sesuai penjumlahan transaksi bulan berjalan. | PASS |
| BR-08 | Transaksi bulan sebelumnya tidak ikut dihitung dalam total bulan berjalan. | PASS |
| BR-09 | Transaksi Tunai dan Digital sama-sama diperhitungkan. | PASS |
| BR-10 | Total bertambah setelah transaksi baru disimpan. | PASS |
| BR-11 | Total diperbarui setelah nominal transaksi diedit. | PASS |
| BR-12 | Total berkurang setelah transaksi dihapus. | PASS |
| BR-13 | Jumlah transaksi diperbarui setelah tambah dan hapus. | PASS |
| BR-14 | Daftar transaksi terbaru tampil di Beranda. | PASS |
| BR-15 | Maksimal lima transaksi terbaru ditampilkan. | PASS |
| BR-16 | Transaksi diurutkan dari tanggal dan waktu terbaru. | PASS |
| BR-17 | Kategori dan ikon sesuai data transaksi. | PASS |
| BR-18 | Nominal dan metode pembayaran sesuai data transaksi. | PASS |
| BR-19 | Menekan transaksi membuka detail yang benar. | PASS |
| BR-20 | Tombol Lihat Semua membuka halaman Riwayat. | PASS |
| BR-21 | Daftar diperbarui setelah tambah, edit, dan hapus transaksi. | PASS |
| BR-22 | Tampilan proporsional pada ukuran font kecil dan normal. | PASS |
| BR-23 | Font besar tidak menyebabkan layout overflow. | PASS |
| BR-24 | Beranda dapat diakses tanpa koneksi internet. | PASS |
| BR-25 | Total dan daftar transaksi tetap benar setelah aplikasi dibuka ulang. | PASS |

## 4. Additional testing — Empty state

Pengujian menggunakan database sementara untuk menjaga data utama. Setelah pengujian, nama database asli `jajanji.db` dikembalikan.

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| BR-26 | Beranda kosong menampilkan total Rp0. | PASS |
| BR-27 | Jumlah transaksi menampilkan 0 transaksi. | PASS |
| BR-28 | Bagian Transaksi Terakhir menampilkan empty state. | PASS |
| BR-29 | Empty state memberikan ajakan mencatat pengeluaran pertama. | PASS |
| BR-30 | Tombol Tambah Pengeluaran tetap berfungsi. | PASS |
| BR-31 | Setelah transaksi pertama disimpan, total dan jumlah transaksi diperbarui. | PASS |
| BR-32 | Empty state berubah menjadi daftar transaksi. | PASS |
| BR-33 | Setelah transaksi uji terakhir dihapus, Beranda kembali menampilkan Rp0 dan empty state. | PASS |
| BR-34 | Nama database asli sudah dikembalikan. | PASS |
| BR-35 | Nama panggilan dan seluruh transaksi asli tetap tersedia. | PASS |
| BR-36 | Flutter Analyze — No issues found. | PASS |
| BR-37 | Flutter Test — All tests passed. | PASS |

## 5. Rekapitulasi

| Indikator | Hasil |
| --- | --- |
| Initial testing | 25/25 PASS |
| Additional testing | 12/12 PASS |
| Pemeriksaan manual dan verifikasi database | 35 PASS |
| Pemeriksaan otomatis (analyze dan test suite) | 2 PASS |
| Total pemeriksaan checklist | 37 |
| FAIL | 0 |
| Belum diuji | 0 |
| Tingkat keberhasilan checklist | 100% |

Jumlah kasus individual dalam test suite tidak dicatat ulang pada tahap ini. Hasil yang dilaporkan adalah All tests passed.

## 6. Temuan dan kesimpulan

Berdasarkan hasil pengujian perangkat Android yang dilaporkan pengembang, fitur Beranda yang telah tersedia memenuhi acceptance criteria KAN-16. Total bulanan tidak mencakup transaksi bulan sebelumnya, daftar transaksi terbaru dibatasi lima item, dan perubahan transaksi tercermin pada ringkasan. Empty state serta transisi ke dan dari kondisi berisi transaksi berfungsi. Penggunaan offline dan persistensi data juga berhasil diverifikasi.

Tidak ada temuan yang memerlukan revisi source code dalam lingkup pengujian ini. Dokumentasi mencatat verifikasi fitur yang telah tersedia, bukan implementasi fitur baru. Status penyelesaian Jira mengikuti finalisasi commit dokumentasi.
