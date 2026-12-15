# KAN-20 — Pengingat Harian Lokal Android (US-05)

**Project:** Jajanji — Digital Entrepreneurship Product Development  
**Sprint:** Sprint 2, Day 2 — 15 Desember 2026  
**Metode:** Verifikasi pengembang pada perangkat Android Samsung SM-A325F dan pengujian otomatis Flutter.

## Acceptance criteria
- Pengguna dapat mengatur waktu pengingat serta mengaktifkan dan menonaktifkannya.
- Notifikasi lokal berfungsi pada perangkat Android dan membuka aplikasi atau alur pencatatan.
- Waktu mengikuti perangkat tanpa label zona waktu.

## Implementasi dan kendala teknis
Implementasi V1 menambahkan model, repository penyimpanan lokal SQLite, service notifikasi, ViewModel, panel pengingat, dan unit test. Dependency notifikasi dan zona waktu serta konfigurasi permission, receiver Android dan Gradle desugaring ditambahkan. Build awal gagal pada `:flutter_timezone:compileDebugKotlin` dengan pesan `Could not close incremental caches`. Penanganan dilakukan dengan menonaktifkan kompilasi incremental Kotlin (`kotlin.incremental=false`), menghentikan daemon Gradle, dan membersihkan cache build plugin terkait. Build berikutnya berhasil dijalankan pada perangkat Android.

## Pengujian V1
| Skenario | Hasil |
|---|---|
| Menu, status, toggle aktif dan nonaktif, dialog waktu, perubahan jam/menit, tampilan waktu, tanpa label zona waktu, konsistensi tema | 9/9 PASS |
| Izin notifikasi, penolakan izin tanpa crash, izin alarm, persistensi jam dan status | 5/5 PASS |
| Notifikasi sesuai jadwal, background, aplikasi ditutup normal, isi notifikasi, membuka aplikasi, penggantian jadwal, pembatalan, offline, tanpa duplikasi | 9/9 PASS |
| Regresi data pengeluaran dan nama, font besar, Flutter Analyze, Flutter Test, build dan instalasi | 6/6 PASS |
| **Total** | **29/29 PASS** |

Notifikasi lokal berhasil ditampilkan pada perangkat. Hasil berdasarkan verifikasi yang dilaporkan pengembang.

## Iterasi V2 — Final HiFi Alignment
Evaluasi terhadap Final High-Fidelity Design AFL 2 halaman 5 dan 10 menghasilkan penyempurnaan A03, A12, A13, dan A14. Pengingat dipisahkan menjadi halaman khusus dengan akses melalui menu Pengaturan dan ikon lonceng Beranda. Tombol Simpan Pengaturan ditempatkan di bagian bawah. Notifikasi menggunakan ikon kecil dompet, tindakan Catat Sekarang menuju formulir A04, serta Nanti Saja untuk menutup notifikasi tanpa membatalkan jadwal berikutnya. Tampilan notifikasi mengikuti sistem Android. Tiga informasi linter terkait kurung kurawal pada struktur `if` ditangani sebelum retesting.

## Retesting V2
| ID | Skenario | Hasil |
|---|---|---|
| A01 | Nama Panggilan di urutan pertama | PASS |
| A02 | Pengingat menjadi menu tersendiri | PASS |
| A03 | Penyimpanan Lokal dan Tentang Jajanji tersedia | PASS |
| A04 | Menu membuka A13 | PASS |
| A05 | Tampilan konsisten dengan HiFi | PASS |
| B01 | Ikon dan judul rata tengah | PASS |
| B02 | Deskripsi rata tengah | PASS |
| B03 | Toggle berfungsi | PASS |
| B04 | Pemilih waktu berfungsi | PASS |
| B05 | Tombol simpan di bawah | PASS |
| B06 | Pengaturan tersimpan setelah Simpan | PASS |
| B07 | Kembali tanpa simpan tidak mengubah pengaturan | PASS |
| B08 | Persistensi waktu dan status | PASS |
| B09 | Responsif pada font besar | PASS |
| C01 | Ikon lonceng di Beranda | PASS |
| C02 | Lonceng membuka Pengingat | PASS |
| C03 | Tambah Pengeluaran tetap berfungsi | PASS |
| D01 | Judul dan isi notifikasi sesuai HiFi | PASS |
| D02 | Ikon kecil dompet | PASS |
| D03 | Catat Sekarang tersedia | PASS |
| D04 | Nanti Saja tersedia | PASS |
| D05 | Catat Sekarang membuka formulir dari background | PASS |
| D06 | Catat Sekarang membuka formulir saat aplikasi ditutup normal | PASS |
| D07 | Nanti Saja menutup notifikasi tanpa membuka aplikasi | PASS |
| D08 | Nanti Saja tidak membatalkan jadwal berikutnya | PASS |
| D09 | Transaksi dari formulir notifikasi berhasil disimpan | PASS |
| D10 | Nonaktif membatalkan jadwal | PASS |
| E01 | Data sebelumnya tersedia | PASS |
| E02 | Ubah nama berfungsi | PASS |
| E03 | Filter periode dan empty state normal | PASS |
| E04 | Flutter Analyze — No issues found | PASS |
| E05 | Flutter Test — All tests passed | PASS |
| E06 | Build Android berhasil | PASS |
| | **Total V2** | **33/33 PASS** |

## Penyempurnaan akhir microcopy
Judul diubah menjadi “Jangan lupa mencatat!” dan deskripsi menjadi “Atur pengingat harian sesuai waktu yang nyaman untukmu.” Perubahan ini memperluas relevansi bahasa bagi pengguna umum tanpa mengubah logika penjadwalan atau navigasi. Pemeriksaan akhir dinyatakan aman oleh pengembang. Seluruh pengujian otomatis V2 telah lulus sebelum perubahan teks; tidak dilakukan pengulangan seluruh rangkaian test khusus untuk perubahan microcopy.

## Kesimpulan
V1: 29/29 PASS. V2: 33/33 PASS. Total 62 pemeriksaan berhasil, termasuk pengujian ulang, bukan 62 skenario unik. Tidak ada kegagalan tersisa berdasarkan hasil yang dilaporkan pengembang. Acceptance criteria terpenuhi dan fitur siap untuk pengujian integrasi Sprint 2. Verifikasi commit dan sinkronisasi repository dilakukan setelah dokumentasi ini ditambahkan.
