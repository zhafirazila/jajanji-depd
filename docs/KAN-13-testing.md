# KAN-13 — Onboarding Tanpa Akun (US-09)

**Sprint 1 — Day 3 | 12 Desember 2026**  
Prioritas: P0 (MVP wajib) | Perangkat: Android Samsung (pengujian manual oleh pengembang).

## Tujuan dan acceptance criteria

Pengguna baru dapat memasukkan nama panggilan tanpa registrasi atau login. Nama tidak boleh kosong, tersimpan secara lokal, dan tampil sebagai sapaan di Beranda. Saat aplikasi dibuka kembali, pengguna langsung masuk Beranda. Acuan: Final HiFi A01 (Welcome), A02 (Kenalan Dulu), dan empty state Beranda.

## Implementasi dan iterasi

- `lib/views/onboarding.dart`: layout responsif melalui `LayoutBuilder`, `SingleChildScrollView`, `ConstrainedBox`, dan `Column` agar CTA berada dekat bawah safe area ketika ruang mencukupi, tetapi konten tetap dapat digulir pada font besar atau saat keyboard tampil.
- Revisi V2 Welcome: kelompok identitas dan manfaat ditata lebih seimbang, logo disesuaikan, tagline dua baris, dan CTA tetap di bawah. Alur Kenalan Dulu dan penyimpanan nama lokal dipertahankan.
- Pengujian onboarding menggunakan database sementara terpisah; database asli `jajanji.db` dikembalikan sebelum finalisasi. Nama dan transaksi sebelumnya dilaporkan tetap tersedia.

## 1. Initial Testing

| ID | Skenario | Hasil aktual |
|---|---|---|
| IT-01 | Welcome tampil saat pertama dibuka | PASS |
| IT-02 | Logo dan identitas tampil | PASS |
| IT-03 | Tiga ikon manfaat rapi dan sejajar | PASS |
| IT-04 | CTA Mulai Mencatat berada dekat bawah | Perlu revisi — bergeser ke atas pada font kecil |
| IT-05 | Mulai Mencatat membuka Kenalan Dulu | PASS |
| IT-06 | Nama kosong ditolak | PASS |
| IT-07 | Nama hanya spasi ditolak | PASS |
| IT-08 | Kolom nama dan tulisan terbaca | PASS |
| IT-09 | CTA Lanjut ke Beranda berada dekat bawah | Perlu revisi — mengikuti posisi kolom nama pada font kecil |
| IT-10 | Nama valid berhasil disimpan | PASS |
| IT-11 | Nama tampil pada sapaan Beranda | PASS |
| IT-12 | Total pengeluaran awal Rp0 | PASS |
| IT-13 | Empty state tampil | PASS |
| IT-14 | Buka ulang aplikasi langsung ke Beranda | PASS |
| IT-15 | Onboarding tanpa internet | PASS |

Rekap awal: 13 PASS, 2 temuan layout. Status IT-04 dan IT-09 dikoreksi mengikuti pengamatan aktual penguji.

## 2. Retesting Responsive Layout

| ID | Skenario | Hasil |
|---|---|---|
| RT-01 | CTA Welcome tetap di bawah pada font kecil | PASS |
| RT-02 | CTA Welcome tetap di bawah pada font normal | PASS |
| RT-03 | CTA Kenalan Dulu tetap di bawah pada font kecil | PASS |
| RT-04 | CTA Kenalan Dulu tetap di bawah pada font normal | PASS |
| RT-05 | Font besar tidak memotong tampilan; dapat di-scroll | PASS |
| RT-06 | Keyboard tidak menimbulkan overflow | PASS |
| RT-07 | Nama kosong dan spasi tetap ditolak | PASS |
| RT-08 | Nama valid tersimpan dan tampil di Beranda | PASS |
| RT-09 | Buka ulang langsung masuk Beranda | PASS |
| RT-10 | Flutter Analyze | PASS — No issues found |
| RT-11 | Flutter Test | PASS — All tests passed |

Rekap retesting: 11/11 PASS. Review visual lanjutan menemukan komposisi Welcome terlalu terkumpul di atas dengan ruang kosong besar sebelum CTA. Revisi V2 menyeimbangkan posisi kelompok konten, ukuran logo, tagline, dan jarak antarelemen tanpa mengubah fungsi CTA.

## 3. Final Verification (Welcome V2)

| ID | Skenario | Hasil |
|---|---|---|
| FV-01 | Logo dan konten Welcome proporsional | PASS |
| FV-02 | Tagline tampil rapi | PASS |
| FV-03 | Tiga ikon manfaat sejajar | PASS |
| FV-04 | CTA Mulai Mencatat tetap di bawah | PASS |
| FV-05 | Tampilan responsif terhadap perubahan font | PASS |
| FV-06 | Kenalan Dulu tetap berfungsi | PASS |
| FV-07 | Database asli dikembalikan | PASS |
| FV-08 | Nama dan transaksi sebelumnya tetap tersimpan | PASS |
| FV-09 | Flutter Analyze | PASS — No issues found |
| FV-10 | Flutter Test | PASS — All tests passed |

Rekap akhir: 10/10 PASS. Seluruh temuan layout awal telah ditangani berdasarkan hasil retesting dan verifikasi pengembang. Jumlah unit test pada pengujian akhir tidak dicatat secara terpisah; hasil yang dilaporkan adalah All tests passed.

## Kesimpulan

Acceptance criteria KAN-13 terpenuhi berdasarkan pengujian yang dilaporkan. Onboarding berfungsi offline tanpa akun, nama tersimpan lokal, sapaan dan empty state tersedia, serta aplikasi kembali ke Beranda setelah dibuka ulang. Layout A01 dan A02 telah disempurnakan agar responsif. Dokumentasi ini menjadi evidence pengujian Sprint 1; commit dan status Jira dicatat setelah push berhasil.
