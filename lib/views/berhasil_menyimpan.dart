import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/tema.dart';
import '../models/pengeluaran.dart';
import '../widgets/komponen.dart';

/// Tujuan navigasi setelah transaksi baru berhasil dicatat.
enum TujuanSetelahSimpan { riwayat, beranda }

/// Layar A06 Final HiFi DEPD: konfirmasi penyimpanan satu transaksi.
///
/// View ini menerima data transaksi yang telah berhasil disimpan. Tidak ada
/// operasi INSERT di sini, sehingga navigasi tidak menambah transaksi ganda.
class BerhasilMenyimpanPage extends StatelessWidget {
  const BerhasilMenyimpanPage({super.key, required this.data});
  final Pengeluaran data;

  @override
  Widget build(BuildContext context) {
    final detail = [
      tanggalLabel(data.tanggal),
      if (data.catatan.isNotEmpty) data.catatan,
    ].join(' · ');
    return Latar(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Berhasil'),
          leading: BackButton(onPressed: () {
            Navigator.pop(context, TujuanSetelahSimpan.beranda);
          }),
        ),
        body: SafeArea(
          // Konten dapat digulir pada layar kecil dan ukuran font besar.
          child: LayoutBuilder(builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 32)
                      .clamp(0.0, double.infinity)
                      .toDouble(),
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const Spacer(flex: 2),
                      Container(
                        width: 104,
                        height: 104,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            Color(0xFFD7FDA5),
                            Color(0xFF70D879),
                          ]),
                          boxShadow: [
                            BoxShadow(color: Color(0x4066D97C), blurRadius: 32)
                          ],
                        ),
                        child: const Icon(Icons.check, color: ink, size: 48),
                      ),
                      const SizedBox(height: 22),
                      const Text('TRANSAKSI TERSIMPAN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: lime, fontSize: 11, letterSpacing: 1)),
                      const SizedBox(height: 10),
                      const Text('Berhasil dicatat!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 10),
                      const Text('Pengeluaran sudah tersimpan di perangkat.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: muted, fontSize: 13)),
                      const SizedBox(height: 26),
                      Panel(
                          child: Column(children: [
                        Text('${data.kategori.label} · ${data.metode.label}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: ink, fontSize: 13)),
                        const SizedBox(height: 8),
                        FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(rupiah(data.nominal),
                                style: const TextStyle(
                                    color: ink,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900))),
                        const SizedBox(height: 8),
                        Text(detail,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: ink, fontSize: 12)),
                      ])),
                      const Spacer(flex: 2),
                      const SizedBox(height: 24),
                      // Mengembalikan pilihan kepada layar asal tanpa
                      // membuat MainShell kedua di navigation stack.
                      TombolUtama(
                          teks: 'Lihat Riwayat',
                          icon: Icons.arrow_forward,
                          onPressed: () => Navigator.pop(
                              context, TujuanSetelahSimpan.riwayat)),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                            foregroundColor: lime,
                            side: const BorderSide(color: emerald),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 12)),
                        onPressed: () =>
                            Navigator.pop(context, TujuanSetelahSimpan.beranda),
                        child: const Text('Kembali ke Beranda'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
