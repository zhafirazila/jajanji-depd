# KAN-18 — Pengujian Pemilihan Bulan dan Tahun

## Identitas

- User story: US-03c — Pemilihan bulan dan tahun
- Sprint: Sprint 2, Day 2 (15 Desember 2026)
- Platform: Android
- Metode: pengujian fungsional manual oleh pengembang, analisis statis dan pengujian otomatis Flutter.
- Referensi implementasi awal: commit [`997cfde`](https://github.com/zhafirazila/jajanji-depd/commit/997cfde).
- Backlog: [KAN-18](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-18).

## Acceptance criteria

1. Pemilih bulan dan tahun memperbarui seluruh rekap pengeluaran.
2. Periode kosong menampilkan Rp0 dan empty state.

## Hasil pengujian awal

| ID | Skenario | Hasil |
|---|---|---|
| A01 | Periode awal sesuai bulan dan tahun berjalan | PASS |
| A02 | Dialog pemilihan periode dapat dibuka | PASS |
| A03 | Bulan dan tahun aktif ditampilkan dengan benar | PASS |
| A04 | Bulan sebelumnya dapat dipilih | PASS |
| A05 | Tahun sebelumnya dapat dipilih | PASS |
| A06 | Tahun mendatang tidak dapat dipilih | PASS |
| A07 | Tombol Terapkan berfungsi | PASS |
| A08 | Tombol Batal tidak mengubah periode | PASS |
| A09 | Dialog V4 tetap proporsional | PASS |
| B01 | Judul periode berubah sesuai pilihan | PASS |
| B02 | Total pengeluaran sesuai periode | PASS |
| B03 | Nominal Tunai sesuai periode | PASS |
| B04 | Nominal Digital sesuai periode | PASS |
| B05 | Nominal setiap kategori sesuai periode | PASS |
| B06 | Persentase dan progress bar kategori diperbarui | PASS |
| B07 | Transaksi periode lain tidak ikut dihitung | PASS |
| B08 | Kembali ke bulan berjalan menampilkan data yang benar | PASS |
| C01 | Total pengeluaran periode kosong Rp0 | PASS |
| C02 | Nominal Tunai dan Digital periode kosong Rp0 | PASS |
| C03 | Empty state kategori tampil sesuai kondisi | PASS |
| C04 | Tidak muncul NaN, Infinity atau kesalahan pembagian nol | PASS |
| C05 | Perpindahan periode kosong ke periode berisi berhasil | PASS |
| C06 | Perpindahan periode berisi ke periode kosong berhasil | PASS |
| D01 | Pemilihan periode berfungsi offline | PASS |
| D02 | Font besar tidak menyebabkan layout overflow | PASS |
| D03 | Filter periode tidak mengubah atau menghapus transaksi | PASS |
| D04 | Flutter analyze: No issues found | PASS |
| D05 | Flutter test: All tests passed | PASS |

## Temuan dan iterasi UI

Pada pengujian periode kosong (November 2026), posisi ikon dan teks empty state pada kartu Berdasarkan Kategori belum tampak terpusat secara konsisten. Fungsi rekap dan nilai Rp0 tetap benar. Penyempurnaan dilakukan pada tata letak empty state di `lib/views/main_shell.dart` agar konten berada di tengah tanpa mengubah judul kartu maupun logika perhitungan.

## Pengujian ulang setelah penyempurnaan

| ID | Skenario | Hasil |
|---|---|---|
| R01 | Ikon empty state berada di tengah kartu | PASS |
| R02 | Teks empty state berada di tengah kartu | PASS |
| R03 | Judul Berdasarkan Kategori tetap rata kiri | PASS |
| R04 | Tampilan periode dengan transaksi tetap normal | PASS |
| R05 | Font besar tidak menyebabkan layout overflow | PASS |
| R06 | Flutter analyze: No issues found | PASS |
| R07 | Flutter test: All tests passed | PASS |

## Ringkasan hasil

| Tahap | PASS | FAIL | Belum diuji |
|---|---:|---:|---:|
| Pemilihan periode | 9 | 0 | 0 |
| Integrasi rekap | 8 | 0 | 0 |
| Empty state | 6 | 0 | 0 |
| Stabilitas dan verifikasi akhir | 5 | 0 | 0 |
| Pengujian ulang UI | 7 | 0 | 0 |
| Total pemeriksaan | 35 | 0 | 0 |

Sebanyak 28 pemeriksaan awal dan 7 pemeriksaan ulang dilaporkan berhasil. Jumlah tersebut mencakup pengulangan pemeriksaan, bukan 35 skenario unik. Jumlah kasus automated test tidak dicatat dalam laporan hasil KAN-18, sehingga tidak dinyatakan secara numerik.

## Kesimpulan

Berdasarkan hasil verifikasi pengembang, kedua acceptance criteria terpenuhi. Rekap mengikuti periode terpilih, periode kosong menampilkan Rp0 dan empty state, serta penyempurnaan tata letak tidak menimbulkan kegagalan pada pengujian ulang yang dilaporkan.
