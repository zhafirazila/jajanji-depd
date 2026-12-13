# Sprint 1 — Review

Proyek Jajanji — Digital Entrepreneurship Product Development (DEPD)

Sprint 1: 10–13 Desember 2026 | Evaluasi: 13 Desember 2026 | Proyek individu: Zhafira Zila Qonita

## Sprint Goal

Pengguna dapat mulai tanpa akun, mencatat dan menyimpan pengeluaran secara offline, lalu membuka, mengedit, dan menghapus transaksi.

## Increment dan hasil review mandiri

Increment Android mencakup onboarding lokal, pencatatan, CRUD, riwayat/detail, dan persistensi offline. Berdasarkan pengujian pengembang, tujuan sprint tercapai pada cakupan yang direncanakan. Review ini merupakan catatan evaluasi proyek individu; tidak mengklaim adanya pertemuan atau persetujuan dosen.

| Backlog | Hasil | Status | Commit utama |
| --- | --- | --- | --- |
| [KAN-10](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-10) | Fondasi Flutter MVVM | Done | [3ca4f2e](https://github.com/zhafirazila/jajanji-depd/commit/3ca4f2e) |
| [KAN-11](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-11) | SQLite dan persistensi offline | Done | [b8f9b77](https://github.com/zhafirazila/jajanji-depd/commit/b8f9b77) |
| [KAN-12](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-12) | Pencatatan dan validasi | Done | [79adc8b](https://github.com/zhafirazila/jajanji-depd/commit/79adc8b) |
| [KAN-13](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-13) | Onboarding tanpa akun | Done | [f8feb19](https://github.com/zhafirazila/jajanji-depd/commit/f8feb19) |
| [KAN-14](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-14) | Riwayat dan detail | Done | [8601d93](https://github.com/zhafirazila/jajanji-depd/commit/8601d93) |
| [KAN-29](https://zhafirazilaqonitaa.atlassian.net/browse/KAN-29) | Edit dan hapus transaksi | Done | [997cfde](https://github.com/zhafirazila/jajanji-depd/commit/997cfde) |

## Alur demonstrasi increment

1. Buka aplikasi dan tunjukkan sapaan yang tersimpan lokal.
2. Tambahkan pengeluaran dengan nominal terformat, kategori, metode, dan tanggal valid.
3. Tunjukkan konfirmasi dan transaksi pada Riwayat.
4. Buka Detail, ubah transaksi, periksa total dan batalkan penghapusan sebelum mengonfirmasi penghapusan transaksi uji.
5. Tunjukkan persistensi setelah membuka ulang dan fungsi offline.

## Kualitas dan Definition of Done

- Acceptance criteria enam backlog terpenuhi berdasarkan hasil pengujian yang dilaporkan; Jira telah mencatat Done.
- UI ditinjau dan diperbaiki melalui iterasi onboarding dan dialog; kesesuaian visual diverifikasi pengembang.
- Regression checklist 25/25 PASS, analyzer tanpa temuan, 17/17 test otomatis PASS.
- Persistensi dan offline terverifikasi; tidak ada kegagalan tersisa dalam cakupan tes.
- Commit/push utama tersedia; dokumentasi pengujian per backlog disiapkan. KAN-14 memiliki commit tambahan dokumentasi yang ID-nya belum dikonfirmasi.
- Self-review dan penerimaan formal Product Owner tidak diklaim sebagai kegiatan terpisah yang telah terjadi tanpa konfirmasi.

## Masukan dan tindak lanjut

Temuan pengembang: format nominal, tanggal mendatang, posisi CTA dan komposisi Welcome, kontras/alignment dialog, dan periode rekap mendatang. Perbaikan telah melalui retesting. Masukan eksternal belum tersedia. Penyempurnaan awal KAN-18 telah tercatat, tetapi status tetap To Do untuk verifikasi penuh Sprint 2.

## Keputusan review

Rekomendasi: lanjutkan Sprint 2 sesuai backlog P0 setelah penutupan Sprint 1. Tidak mengklaim rilis final atau demo eksternal telah berlangsung.
