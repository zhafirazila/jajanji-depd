# KAN-19 — Pengaturan Nama Panggilan

## 1. Informasi pengujian

- Proyek: Jajanji — Digital Entrepreneurship Product Development
- User story: US-09a
- Sprint: Sprint 2 — Day 2
- Tanggal: 15 Desember 2026
- Metode: pengujian fungsional pada perangkat Android oleh pengembang serta pemeriksaan Flutter Analyze dan Flutter Test.
- Jira: https://zhafirazilaqonitaa.atlassian.net/browse/KAN-19

## 2. Acceptance criteria

1. Nama valid tersimpan secara lokal dan sapaan diperbarui.
2. Setelah perubahan nama, pengguna kembali ke Pengaturan, bukan Welcome.

## 3. Hasil verifikasi awal

| ID | Skenario | Hasil |
|---|---|---|
| A01 | Menu Pengaturan dapat dibuka | PASS |
| A02 | Nama panggilan saat ini ditampilkan dengan benar | PASS |
| A03 | Menu ubah nama panggilan dapat dibuka | PASS |
| A04 | Tampilan ubah nama konsisten dengan tema aplikasi | PASS |
| A05 | Kembali atau batal mengarah ke Pengaturan, bukan Welcome | PASS |
| B01 | Nama kosong tidak dapat disimpan | PASS |
| B02 | Nama yang hanya berisi spasi tidak dapat disimpan | PASS |
| B03 | Pesan validasi ditampilkan dengan jelas | PASS |
| B04 | Nama valid berhasil disimpan | PASS |
| B05 | Pembatalan tidak mengubah nama sebelumnya | PASS |
| C01 | Setelah menyimpan, pengguna kembali ke Pengaturan | PASS |
| C02 | Nama terbaru tampil pada Pengaturan | PASS |
| C03 | Sapaan Beranda diperbarui | PASS |
| C04 | Nama bertahan setelah aplikasi ditutup dan dibuka kembali | PASS |
| C05 | Perubahan nama tidak mengubah atau menghapus data pengeluaran | PASS |
| C06 | Fitur berfungsi tanpa internet | PASS |
| D01 | Tidak terjadi overflow pada ukuran font besar | PASS |
| D02 | Flutter Analyze — No issues found | PASS |
| D03 | Flutter Test — All tests passed | PASS |

**Hasil awal: 19/19 PASS.**

## 4. Temuan dan penyempurnaan UI

Pada verifikasi awal, fungsi perubahan nama telah berjalan sesuai acceptance criteria. Namun, judul dan deskripsi masih rata kiri, sedangkan tombol Simpan Nama berada langsung di bawah input. Posisi tersebut kurang konsisten dengan tata letak onboarding dan kurang optimal untuk jangkauan jempol.

Penyempurnaan pada `lib/views/onboarding.dart` berfokus pada perataan tengah judul dan deskripsi, penempatan tombol di bagian bawah melalui layout responsif, serta keterbacaan teks input. Logika penyimpanan lokal dan navigasi tidak menjadi sasaran perubahan. Karena halaman Ubah Nama berbagi widget dengan onboarding, fungsi halaman Kenalan Dulu turut diperiksa kembali.

## 5. Pengujian ulang setelah penyempurnaan

| ID | Skenario | Hasil |
|---|---|---|
| R01 | Judul Ubah nama panggilan berada di tengah | PASS |
| R02 | Deskripsi berada di tengah | PASS |
| R03 | Tombol Simpan Nama berada di bawah layar | PASS |
| R04 | Warna teks input dapat dibaca dengan jelas | PASS |
| R05 | Tampilan tetap responsif saat keyboard terbuka | PASS |
| R06 | Tidak terjadi overflow saat ukuran font diperbesar | PASS |
| R07 | Nama dapat disimpan dan pengguna kembali ke Pengaturan | PASS |
| R08 | Halaman Kenalan Dulu tetap berfungsi normal | PASS |
| R09 | Flutter Analyze — No issues found | PASS |
| R10 | Flutter Test — All tests passed | PASS |

**Hasil pengujian ulang: 10/10 PASS.**

## 6. Ringkasan dan kesimpulan

| Tahap | PASS | FAIL | Belum diuji |
|---|---:|---:|---:|
| Verifikasi awal | 19 | 0 | 0 |
| Pengujian ulang | 10 | 0 | 0 |
| Total pemeriksaan | 29 | 0 | 0 |

Total mencakup pemeriksaan yang diulang, bukan 29 skenario unik. Hasil pengujian otomatis dicatat berdasarkan laporan pengembang; jumlah unit/widget test tidak dirinci pada verifikasi ini.

Berdasarkan hasil pengujian, kedua acceptance criteria terpenuhi. Penyempurnaan UI berhasil tanpa temuan regresi pada penyimpanan nama, navigasi, maupun halaman onboarding yang diuji. Backlog siap difinalisasi setelah perubahan dan dokumentasi tersinkronisasi dengan repository GitHub.
