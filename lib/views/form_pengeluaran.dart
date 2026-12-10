import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../core/format.dart';
import '../core/tema.dart';
import '../models/pengeluaran.dart';
import '../viewmodels/form_pengeluaran_viewmodel.dart';
import '../viewmodels/pengeluaran_viewmodel.dart';
import '../widgets/komponen.dart';

Future<bool?> bukaForm(BuildContext context, {Pengeluaran? awal}) =>
    Navigator.of(context).push<bool>(MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
            create: (_) => FormPengeluaranViewModel(awal),
            child: const FormPengeluaranPage())));

class FormPengeluaranPage extends StatelessWidget {
  const FormPengeluaranPage({super.key});
  @override
  Widget build(BuildContext context) {
    final form = context.watch<FormPengeluaranViewModel>();
    final vm = context.watch<PengeluaranViewModel>();
    final edit = form.id != null;
    return Latar(
        child: Scaffold(
            appBar: AppBar(
                title: Text(edit ? 'Edit Pengeluaran' : 'Tambah Pengeluaran')),
            body: SafeArea(
                child: ListView(padding: const EdgeInsets.all(16), children: [
              Panel(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    const _Label('Nominal pengeluaran'),
                    TextFormField(
                        initialValue: form.nominal,
                        style: const TextStyle(
                            color: ink,
                            fontSize: 24,
                            fontWeight: FontWeight.w800),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(12)
                        ],
                        decoration: const InputDecoration(
                            prefixText: 'Rp ',
                            prefixStyle: TextStyle(color: ink),
                            hintText: '0'),
                        onChanged: (v) => form.nominal = v),
                    const SizedBox(height: 18),
                    const _Label('Kategori · Pilih satu'),
                    GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1.18,
                        children: Kategori.values
                            .map((k) => _Pilihan(
                                aktif: form.kategori == k,
                                onTap: () => form.pilihKategori(k),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IkonKategori(k, size: 32),
                                      const SizedBox(height: 5),
                                      FittedBox(
                                          child: Text(k.label,
                                              style: const TextStyle(
                                                  fontSize: 12, color: ink)))
                                    ])))
                            .toList()),
                    const SizedBox(height: 18),
                    const _Label('Catatan (opsional)'),
                    TextFormField(
                        initialValue: form.catatan,
                        style: const TextStyle(color: ink),
                        maxLength: 120,
                        decoration: const InputDecoration(
                            hintText: 'Contoh: makan siang',
                            counterStyle: TextStyle(color: ink)),
                        onChanged: (v) => form.catatan = v,
                        textInputAction: TextInputAction.done),
                    const SizedBox(height: 10),
                    const _Label('Metode pembayaran'),
                    Row(
                        children: Pembayaran.values
                            .map((m) => Expanded(
                                child: Padding(
                                    padding: const EdgeInsets.all(3),
                                    child: _Pilihan(
                                        aktif: form.metode == m,
                                        onTap: () => form.pilihMetode(m),
                                        child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 14),
                                            child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                      m == Pembayaran.tunai
                                                          ? Icons
                                                              .payments_outlined
                                                          : Icons.qr_code,
                                                      color: ink,
                                                      size: 18),
                                                  const SizedBox(width: 5),
                                                  Text(m.label,
                                                      style: const TextStyle(
                                                          color: ink))
                                                ]))))))
                            .toList()),
                    const SizedBox(height: 18),
                    const _Label('Tanggal (otomatis)'),
                    _Pilihan(
                        aktif: false,
                        onTap: () async {
                          final d = await showDatePicker(
                              context: context,
                              initialDate: form.tanggal,
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100, 12, 31));
                          if (d != null && context.mounted) {
                            form.pilihTanggal(DateTime(d.year, d.month, d.day,
                                form.tanggal.hour, form.tanggal.minute));
                          }
                        },
                        child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(children: [
                              Expanded(
                                  child: Text(tanggalLabel(form.tanggal),
                                      style: const TextStyle(color: ink))),
                              const Icon(Icons.calendar_today_outlined,
                                  color: ink, size: 18)
                            ]))),
                    if (form.error != null) ...[
                      const SizedBox(height: 12),
                      Text(form.error!,
                          style: const TextStyle(
                              color: Color(0xFFAD3038),
                              fontWeight: FontWeight.bold))
                    ]
                  ])),
              const SizedBox(height: 12),
              const Text('Data disimpan lokal, tanpa internet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 12)),
              const SizedBox(height: 24),
              TombolUtama(
                  teks: vm.menyimpan
                      ? 'Menyimpan...'
                      : edit
                          ? 'Simpan Perubahan'
                          : 'Simpan Pengeluaran',
                  icon: Icons.check,
                  onPressed: vm.menyimpan
                      ? null
                      : () async {
                          FocusScope.of(context).unfocus();
                          final data = form.validasi();
                          if (data == null) return;
                          final ok = await vm.simpan(data);
                          if (!context.mounted) return;
                          if (!ok) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Gagal menyimpan transaksi. Coba lagi.')));
                            return;
                          }
                          await showDialog<void>(
                              context: context,
                              builder: (c) =>
                                  AlertDialog(
                                      icon: const Icon(
                                          Icons.check_circle_outline,
                                          color: lime,
                                          size: 48),
                                      title: Text(edit
                                          ? 'Perubahan tersimpan'
                                          : 'Berhasil dicatat!'),
                                      content: Text(
                                          '${rupiah(data.nominal)} · ${data.kategori.label}'),
                                      actions: [
                                        TextButton(
                                            onPressed: () => Navigator.pop(c),
                                            child: const Text('Selesai'))
                                      ]));
                          if (context.mounted) Navigator.pop(context, true);
                        })
            ]))));
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(text,
          style: const TextStyle(color: ink, fontWeight: FontWeight.w700)));
}

class _Pilihan extends StatelessWidget {
  const _Pilihan(
      {required this.aktif, required this.child, required this.onTap});
  final bool aktif;
  final Widget child;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
      color: aktif ? lime : const Color(0xFFEAF7EC),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
              decoration: BoxDecoration(
                  border:
                      Border.all(color: aktif ? ink : const Color(0xFFB7D8C3)),
                  borderRadius: BorderRadius.circular(14)),
              child: child)));
}
