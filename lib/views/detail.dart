import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/format.dart';
import '../core/tema.dart';
import '../models/pengeluaran.dart';
import '../viewmodels/pengeluaran_viewmodel.dart';
import '../widgets/komponen.dart';
import 'form_pengeluaran.dart';

void bukaDetail(BuildContext context, Pengeluaran p) => Navigator.of(context)
    .push(MaterialPageRoute(builder: (_) => DetailPage(id: p.id!)));

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PengeluaranViewModel>();
    final matches = vm.data.where((p) => p.id == id);
    final p = matches.isEmpty ? null : matches.first;
    return Latar(
        child: Scaffold(
            appBar: AppBar(title: const Text('Detail Transaksi')),
            body: SafeArea(
                child: p == null
                    ? Center(
                        child: Text(vm.loading
                            ? 'Memuat...'
                            : 'Transaksi tidak tersedia'))
                    : ListView(padding: const EdgeInsets.all(20), children: [
                        const SizedBox(height: 24),
                        Center(child: IkonKategori(p.kategori, size: 76)),
                        const SizedBox(height: 16),
                        const Text('PENGELUARAN',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: lime,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(rupiah(-p.nominal),
                                style: const TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w900))),
                        const SizedBox(height: 20),
                        Panel(
                            child: Column(children: [
                          _baris('Kategori', p.kategori.label),
                          _baris('Metode pembayaran', p.metode.label),
                          _baris('Tanggal', tanggalLabel(p.tanggal)),
                          _baris('Catatan', p.catatan.isEmpty ? '—' : p.catatan)
                        ])),
                        const SizedBox(height: 24),
                        TombolUtama(
                            teks: 'Edit Pengeluaran',
                            icon: Icons.edit_outlined,
                            onPressed: vm.menyimpan
                                ? null
                                : () => bukaForm(context, awal: p)),
                        const SizedBox(height: 10),
                        FilledButton.icon(
                            style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFFAD3038),
                                foregroundColor: Colors.white,
                                minimumSize: const Size.fromHeight(52)),
                            onPressed: vm.menyimpan
                                ? null
                                : () async {
                                    final yakin = await showDialog<bool>(
                                        context: context,
                                        builder: (c) => AlertDialog(
                                                title: const Text(
                                                    'Hapus transaksi?'),
                                                content: Text(
                                                    'Pengeluaran ${rupiah(p.nominal)} akan dihapus permanen.'),
                                                actions: [
                                                  TextButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                              c, false),
                                                      child:
                                                          const Text('Batal')),
                                                  FilledButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                              c, true),
                                                      child:
                                                          const Text('Hapus'))
                                                ]));
                                    if (yakin != true || !context.mounted) {
                                      return;
                                    }
                                    final ok = await vm.hapus(id);
                                    if (!context.mounted) return;
                                    if (ok) {
                                      Navigator.pop(context);
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                              content: Text(
                                                  'Transaksi gagal dihapus.')));
                                    }
                                  },
                            icon: const Icon(Icons.delete_outline),
                            label: const Text('Hapus Transaksi'))
                      ]))));
  }

  Widget _baris(String a, String b) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Text(a, style: const TextStyle(color: ink))),
        const SizedBox(width: 10),
        Expanded(
            child: Text(b,
                textAlign: TextAlign.right,
                style:
                    const TextStyle(color: ink, fontWeight: FontWeight.bold)))
      ]));
}
