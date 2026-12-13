# KAN-29 — Dokumentasi Pengujian Edit dan Hapus Transaksi

## 1. Informasi Pengujian

| Aspek | Keterangan |
|---|---|
| Project | Jajanji — Digital Entrepreneurship Product Development |
| User Story | US-02b — Edit & hapus transaksi |
| Issue | KAN-29 |
| Sprint | Sprint 1, Day 4 |
| Tanggal | 13 Desember 2026 |
| Prioritas | P0 |
| Metode | Pengujian manual Android, widget test, dan static analysis |

## 2. Acceptance Criteria

- Perubahan transaksi tersimpan secara lokal dan langsung tercermin pada tampilan.
- Penghapusan transaksi memerlukan konfirmasi.
- Pembatalan edit atau hapus tidak mengubah data.

## 3. Initial Testing

Hasil awal: 32 PASS, 1 belum diuji, 0 FAIL. Skenario kategori yang belum diuji kemudian berhasil diverifikasi pada retesting V3.

| No. | Skenario | Hasil akhir |
|---|---|---|
| 1 | Tombol Edit tersedia pada Detail | PASS |
| 2 | Tombol Edit membuka form | PASS |
| 3 | Nominal awal terisi dengan format Rupiah | PASS |
| 4 | Kategori sebelumnya otomatis terpilih | PASS (V3) |
| 5 | Catatan sebelumnya terisi | PASS |
| 6 | Metode pembayaran sebelumnya terpilih | PASS |
| 7 | Tanggal sebelumnya terisi | PASS |
| 8 | Nominal dapat diubah | PASS |
| 9 | Kategori dapat diubah | PASS |
| 10 | Catatan dapat diubah | PASS |
| 11 | Metode pembayaran dapat diubah | PASS |
| 12 | Tanggal dapat diubah tanpa memilih masa depan | PASS |
| 13 | Nominal kosong atau nol ditolak | PASS |
| 14 | Simpan Perubahan berfungsi | PASS |
| 15 | Konfirmasi perubahan ditampilkan | PASS |
| 16 | Detail menampilkan data terbaru | PASS |
| 17 | Riwayat menampilkan data terbaru | PASS |
| 18 | Edit tidak menghasilkan transaksi ganda | PASS |
| 19 | Total Beranda diperbarui setelah edit | PASS |
| 20 | Pembatalan edit tidak mengubah data | PASS |
| 21 | Perubahan bertahan setelah aplikasi dibuka ulang | PASS |
| 22 | Tombol Hapus tersedia | PASS |
| 23 | Hapus menampilkan dialog konfirmasi | PASS |
| 24 | Dialog menjelaskan konsekuensi penghapusan | PASS |
| 25 | Batal tidak menghapus transaksi | PASS |
| 26 | Konfirmasi menghapus transaksi A | PASS |
| 27 | Transaksi terhapus tidak muncul di Riwayat | PASS |
| 28 | Total pengeluaran diperbarui setelah hapus | PASS |
| 29 | Transaksi B dan transaksi lain tetap aman | PASS |
| 30 | Transaksi terhapus tidak muncul kembali setelah restart | PASS |
| 31 | Edit berfungsi offline | PASS |
| 32 | Hapus berfungsi offline | PASS |
| 33 | Form dan dialog terbaca pada ukuran font berbeda | PASS |

## 4. Temuan dan Iterasi Pengembangan

| Iterasi | Temuan | Tindak lanjut |
|---|---|---|
| V1 | Dialog bawaan kurang konsisten dengan identitas visual aplikasi | Komponen dialog reusable untuk konfirmasi hapus, kalender transaksi, dan pemilihan periode |
| V2 | Tombol aksi kurang simetris dan ringkasan periode kurang proporsional | Tombol sama lebar, peningkatan kontras, panel ringkasan periode |
| V3 | Ringkasan tanggal dan periode belum rata tengah | Center alignment pada label, nilai, ikon ringkasan periode, dan keterangan batas tanggal |
| V4 | Periode rekap mendatang masih dapat dipilih | Batas tahun dan bulan mengikuti waktu perangkat; bulan pada tahun sebelumnya tetap tersedia |
| Test fix V4 | Widget test gagal menemukan elemen dropdown tahun (`Bad state: No element`) | Pengujian perubahan tahun melalui callback; interaksi dropdown tetap diverifikasi secara manual |

Penyempurnaan dialog hapus berada dalam lingkup KAN-29. Kalender transaksi merupakan regression dan penyempurnaan KAN-12. Pemilih periode merupakan pekerjaan pendukung KAN-18; penyempurnaan ini tidak menyatakan keseluruhan KAN-18 selesai.

## 5. Final Retesting V3

### A. Dialog konfirmasi hapus

- PASS — Ikon tempat sampah dan judul berada di tengah.
- PASS — Nominal berada di tengah dan sesuai data asli.
- PASS — Deskripsi penghapusan terbaca jelas.
- PASS — Tombol Batal dan Hapus sama lebar dan simetris.
- PASS — Tombol Hapus berwarna merah.
- PASS — Batal tidak menghapus transaksi.
- PASS — Konfirmasi Hapus berhasil menghapus transaksi.

### B. Dialog pemilihan periode

- PASS — Judul dan deskripsi proporsional.
- PASS — Pilihan tahun berfungsi.
- PASS — Dua belas bulan tersedia dan rapi.
- PASS — Bulan terpilih memiliki indikator warna.
- PASS — Ikon, label, dan nama periode berada di tengah.
- PASS — Ringkasan periode berubah sesuai pilihan.
- PASS — Batal dan Terapkan sama lebar dan simetris.
- PASS — Terapkan memperbarui periode Rekap.
- PASS — Batal mempertahankan periode sebelumnya.

### C. Dialog kalender transaksi

- PASS — Kalender menggunakan bahasa Indonesia.
- PASS — Label dan tanggal terpilih berada di tengah.
- PASS — Susunan hari dan tanggal sesuai.
- PASS — Pilihan tahun dan navigasi bulan berfungsi.
- PASS — Tanggal hari ini dapat dipilih.
- PASS — Tanggal sebelumnya dapat dipilih.
- PASS — Tanggal mendatang tidak dapat dipilih.
- PASS — Keterangan batas tanggal rata tengah dan terbaca.
- PASS — Batal dan Pilih sama lebar dan simetris.
- PASS — Pilih memperbarui tanggal formulir.
- PASS — Batal mempertahankan tanggal sebelumnya.

### D. Regression testing dan final verification

- PASS — Kategori sebelumnya otomatis terpilih saat edit.
- PASS — Edit berhasil tanpa transaksi ganda.
- PASS — Format Rupiah tetap berfungsi.
- PASS — Dialog proporsional pada font kecil dan normal.
- PASS — Font besar tidak menyebabkan overflow.
- PASS — Warna dan kontras mudah dibaca.
- PASS — Ketiga dialog memiliki desain konsisten.
- PASS — Data sebelumnya tetap aman.
- PASS — Flutter Analyze: No issues found.
- PASS — Flutter Test: All tests passed.

**Hasil V3: 37/37 PASS, 0 FAIL.**

## 6. Final Retesting V4

### A. Validasi tahun dan bulan

- PASS — Tahun berjalan (2026) dapat dipilih.
- PASS — Tahun sebelumnya dapat dipilih.
- PASS — Tahun 2027 dan seterusnya tidak tersedia.
- PASS — Desember 2026 dapat dipilih.
- PASS — Seluruh 12 bulan pada tahun sebelumnya dapat dipilih.

### B. Fungsi filter Rekap

- PASS — Ringkasan periode berubah sesuai bulan dan tahun.
- PASS — Terapkan memperbarui periode Rekap.
- PASS — Data Rekap sesuai periode terpilih.
- PASS — Batal mempertahankan periode sebelumnya.
- PASS — Periode tanpa transaksi menampilkan empty state tanpa error.

### C. Tampilan dan regression testing

- PASS — Keterangan batas periode rata tengah dan terbaca.
- PASS — Batal dan Terapkan tetap simetris.
- PASS — Ringkasan periode tetap rata tengah.
- PASS — Kalender transaksi tetap membatasi tanggal maksimal hari ini.
- PASS — Dialog konfirmasi hapus tetap berfungsi.
- PASS — Data sebelumnya tetap aman.

### D. Pengujian otomatis

- PASS — Widget test pembatasan bulan mendatang.
- PASS — Flutter Analyze: No issues found.
- PASS — Flutter Test: 17/17 PASS.

**Hasil V4: 19/19 PASS, 0 FAIL, 0 belum diuji.**

Karena pengujian manual dilakukan pada bulan Desember, pembatasan bulan mendatang dalam tahun berjalan diverifikasi melalui widget test tanpa mengubah tanggal perangkat.

## 7. Rekapitulasi

| Tahap | Hasil |
|---|---|
| Initial testing | 32 PASS, 1 belum diuji, 0 FAIL |
| Initial testing setelah verifikasi kategori | 33/33 PASS |
| Final retesting V3 | 37/37 PASS |
| Final retesting V4 | 19/19 PASS |
| Static analysis akhir | No issues found |
| Pengujian otomatis akhir | 17/17 PASS |

Jumlah pengujian antar tahap tidak dijumlahkan sebagai skenario unik karena sebagian merupakan pengujian ulang dan pemeriksaan otomatis yang sama. Hasil didasarkan pada pengujian perangkat Android dan terminal yang dilaporkan pengembang.

## 8. Kesimpulan

Acceptance criteria KAN-29 terpenuhi. Edit dan hapus berfungsi, pembatalan mempertahankan data, perubahan tercermin pada tampilan, dan data lokal tetap aman. Penyempurnaan dialog serta batas periode telah diverifikasi tanpa kegagalan tersisa pada pengujian akhir. KAN-29 siap difinalisasi setelah commit dan sinkronisasi GitHub terverifikasi. KAN-18 tetap memerlukan verifikasi menyeluruh pada Sprint 2.
