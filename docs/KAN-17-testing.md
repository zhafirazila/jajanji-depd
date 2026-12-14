# KAN-17 — Pengujian Rekap Kategori dan Metode Pembayaran

## 1. Identitas pekerjaan

| Atribut | Keterangan |
| --- | --- |
| Project | Jajanji — Digital Entrepreneurship Product Development (DEPD) |
| Backlog | KAN-17 / US-03b |
| Sprint | Sprint 2 — Day 1 |
| Tanggal pengujian | 14 Desember 2026 |
| Prioritas | P0 (MVP wajib) |
| Metode | Pengujian manual fungsional, akurasi perhitungan, dan responsivitas pada perangkat Android |

## 2. Acceptance criteria

Total pengeluaran, nominal tunai dan digital, nominal setiap kategori, serta persentase kategori konsisten dengan data periode terpilih. Pembulatan persentase ditangani dengan benar.

## 3. Metode pengujian

Pengujian dilakukan terhadap fitur Rekap yang telah tersedia. Pemeriksaan mencakup kesesuaian data transaksi dengan ringkasan, agregasi kategori dan metode pembayaran, pembaruan setelah operasi tambah/edit/hapus, serta stabilitas penggunaan offline. Hasil berikut didasarkan pada verifikasi manual pengembang. Tidak diperlukan perubahan source code berdasarkan hasil pengujian ini.

## 4. Hasil pengujian

### A. Tampilan Rekap

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| RK-01 | Tab Rekap dapat dibuka melalui navigasi bawah. | PASS |
| RK-02 | Judul dan periode pengeluaran tampil dengan benar. | PASS |
| RK-03 | Total pengeluaran menggunakan format Rupiah. | PASS |
| RK-04 | Ringkasan Tunai dan Digital tampil dengan jelas. | PASS |
| RK-05 | Daftar kategori dan ikon tampil dengan benar. | PASS |
| RK-06 | Progress bar dan persentase kategori terbaca jelas. | PASS |

### B. Akurasi perhitungan

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| RK-07 | Total Rekap sesuai penjumlahan transaksi pada periode terpilih. | PASS |
| RK-08 | Total Tunai sesuai seluruh transaksi tunai pada periode terpilih. | PASS |
| RK-09 | Total Digital sesuai seluruh transaksi digital pada periode terpilih. | PASS |
| RK-10 | Total Tunai + Digital sama dengan total pengeluaran. | PASS |
| RK-11 | Nominal setiap kategori sesuai jumlah transaksi kategori tersebut. | PASS |
| RK-12 | Beberapa transaksi dalam kategori yang sama dijumlahkan dengan benar. | PASS |
| RK-13 | Persentase kategori sesuai rumus nominal kategori dibagi total pengeluaran dikali 100%. | PASS |
| RK-14 | Panjang progress bar sesuai persentase kategori. | PASS |
| RK-15 | Total nominal seluruh kategori sama dengan total pengeluaran. | PASS |
| RK-16 | Pembulatan persentase wajar dan tidak menyebabkan error. | PASS |
| RK-17 | Transaksi dari periode lain tidak ikut dihitung. | PASS |

### C. Pembaruan data

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| RK-18 | Rekap otomatis diperbarui setelah transaksi baru disimpan. | PASS |
| RK-19 | Rekap otomatis diperbarui setelah transaksi diedit. | PASS |
| RK-20 | Rekap otomatis diperbarui setelah transaksi dihapus. | PASS |
| RK-21 | Perubahan kategori memperbarui ringkasan kategori terkait. | PASS |
| RK-22 | Perubahan metode pembayaran memperbarui nominal Tunai dan Digital. | PASS |
| RK-23 | Total Rekap bulan berjalan konsisten dengan total Beranda. | PASS |

### D. Responsivitas dan stabilitas

| ID | Skenario pengujian | Hasil |
| --- | --- | --- |
| RK-24 | Tampilan Rekap proporsional pada ukuran font kecil dan normal. | PASS |
| RK-25 | Font besar tidak menyebabkan layout overflow. | PASS |
| RK-26 | Rekap dapat diakses tanpa koneksi internet. | PASS |
| RK-27 | Perhitungan tetap benar setelah aplikasi ditutup dan dibuka kembali. | PASS |

## 5. Rekapitulasi

| Kelompok | Total | PASS | FAIL |
| --- | ---: | ---: | ---: |
| Tampilan Rekap | 6 | 6 | 0 |
| Akurasi perhitungan | 11 | 11 | 0 |
| Pembaruan data | 6 | 6 | 0 |
| Responsivitas dan stabilitas | 4 | 4 | 0 |
| **Total** | **27** | **27** | **0** |

- Belum diuji dalam checklist ini: 0.
- Tingkat keberhasilan pengujian manual: 100%.
- Flutter Analyze dan Flutter Test pada verifikasi akhir KAN-16 telah dilaporkan berhasil. Hasil pengulangan khusus KAN-17 belum dikonfirmasi dan tidak dihitung dalam 27 skenario manual di atas.

## 6. Kesimpulan dan tindak lanjut

Seluruh 27 skenario manual KAN-17 berhasil. Ringkasan kategori dan metode pembayaran konsisten dengan transaksi pada periode terpilih. Pembaruan data setelah tambah, edit, dan hapus, pembulatan persentase, tampilan responsif, serta akses offline dilaporkan berfungsi dengan baik. Acceptance criteria US-03b terpenuhi berdasarkan hasil pengujian tersebut. Tidak ada perubahan kode yang diperlukan untuk KAN-17.

Verifikasi menyeluruh terhadap pemilihan bulan/tahun, pembatasan periode mendatang, dan empty state pada periode tanpa transaksi dilanjutkan pada KAN-18 sesuai alokasi Sprint 2. Hasil KAN-17 tidak digunakan untuk mengklaim penyelesaian KAN-18.
