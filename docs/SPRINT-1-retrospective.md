# Sprint 1 — Retrospective

Proyek Jajanji — Digital Entrepreneurship Product Development (DEPD)

Sprint 1: 10–13 Desember 2026 | Evaluasi: 13 Desember 2026 | Proyek individu: Zhafira Zila Qonita

## Refleksi proses (proyek individu)

Catatan berikut disusun dari kejadian pengembangan dan pengujian 10–13 Desember. Ini merupakan bahan refleksi mandiri untuk ditinjau pengembang, bukan notulen pertemuan tim.

| Aspek | Observasi aktual |
| --- | --- |
| Berjalan baik | Pengerjaan per backlog, checklist Android, iterasi UI berdasarkan temuan nyata, commit dengan ID Jira, dan pengujian offline/persistensi. |
| Berjalan baik | Database sementara untuk onboarding/empty state menjaga data awal; pengembalian database asli telah diverifikasi. |
| Kendala | Duplikasi nama NominalInputFormatter menyebabkan ambiguous import; diselesaikan dengan menyembunyikan deklarasi duplikat pada import terkait. |
| Kendala | Versi aplikasi lama masih tampil setelah perubahan; build ulang berhasil menampilkan perubahan. |
| Kendala | Posisi CTA dan komposisi Welcome berubah mengikuti font; dua iterasi layout memperbaikinya. |
| Kendala | Dialog memerlukan beberapa iterasi untuk kontras, simetri, dan alignment; periode mendatang sempat tersedia. |
| Kendala | Widget test dropdown gagal menemukan elemen; metode test diperbaiki, dilengkapi pengujian manual. |
| Kendala | Terminal sempat berada pada project MAD, bukan DEPD; lokasi project dikoreksi. Dokumentasi KAN-14 memerlukan commit tambahan karena isi sebelumnya kosong. |

## Usulan tindakan Sprint 2

| Tindakan | Kriteria keberhasilan | Owner |
| --- | --- | --- |
| Cek folder terminal sebelum menjalankan perintah | Lokasi DEPD/jajanji dipastikan sebelum format, analyze, test, dan commit. | Zhafira |
| Periksa diff dan isi dokumen sebelum staging | Git diff/status dan isi MD diperiksa sebelum commit; working tree dicek setelah push. | Zhafira |
| Uji UI sejak awal pada font kecil, normal, besar | CTA, dialog, keyboard, scroll dan kontras diperiksa sebelum finalisasi. | Zhafira |
| Uji batas tanggal/periode secara dinamis | Widget test dengan tanggal terkontrol dan manual test perangkat. | Zhafira |
| Pertahankan checklist dan commit per backlog | Evidence aktual tercatat di Jira; pengujian gagal/N/A tidak disamarkan. | Zhafira |
| Prioritaskan P0 dan pantau kapasitas | Rekap, pengingat, QA, dan build diprioritaskan sesuai rencana; waktu aktual dicatat jika tersedia. | Zhafira |

## Catatan kapasitas

Rencana Sprint 1 adalah 10 jam pekerjaan inti dan 2 jam buffer. Total waktu aktif aktual tidak tersedia, sehingga tidak dihitung dari selisih waktu commit atau diklaim sesuai estimasi.
