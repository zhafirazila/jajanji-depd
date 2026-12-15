import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/format.dart';
import '../core/nominal_input_formatter.dart';
import '../core/tema.dart';
import '../models/pengeluaran.dart' hide NominalInputFormatter;
import '../viewmodels/form_pengeluaran_viewmodel.dart';
import '../viewmodels/pengeluaran_viewmodel.dart';
import '../widgets/komponen.dart';
import '../widgets/dialog_jajanji.dart';
import 'berhasil_menyimpan.dart';

/// Membuka form tambah atau edit dengan ViewModel khusus untuk satu transaksi.
/// Callback navigasi hanya dipanggil untuk transaksi baru yang berhasil.
/// Nilai true tetap menandakan penyimpanan berhasil bagi pemanggil lama.
Future<bool?> bukaForm(
  BuildContext context, {
  Pengeluaran? awal,
  ValueChanged<TujuanSetelahSimpan>? onTujuan,
}) async {
  TujuanSetelahSimpan? tujuan;
  final hasil = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
        settings: RouteSettings(
            name: awal == null ? 'tambah_pengeluaran' : 'edit_pengeluaran'),
        builder: (_) => ChangeNotifierProvider(
              create: (_) => FormPengeluaranViewModel(awal),
              child: FormPengeluaranPage(onTujuan: (value) => tujuan = value),
            )),
  );
  final tujuanAkhir = tujuan;
  if (context.mounted && hasil == true && tujuanAkhir != null) {
    onTujuan?.call(tujuanAkhir);
  }
  return hasil;
}

/// View formulir A04/A05 (tambah) dan A09 (edit) Final HiFi DEPD.
/// Logika validasi berada di FormPengeluaranViewModel; penyimpanan dilakukan
/// melalui PengeluaranViewModel dan repository yang sudah ada.
class FormPengeluaranPage extends StatefulWidget {
  const FormPengeluaranPage({super.key, this.onTujuan});
  final ValueChanged<TujuanSetelahSimpan>? onTujuan;

  @override
  State<FormPengeluaranPage> createState() => _FormPengeluaranPageState();
}

class _FormPengeluaranPageState extends State<FormPengeluaranPage> {
  bool _sedangProses = false;
  static const _merah = Color(0xFFAD3038);

  /// Satu aksi Simpan memvalidasi dan menulis satu transaksi.
  /// Kunci lokal mencegah ketukan berulang selama penyimpanan dan navigasi.
  Future<void> _simpan() async {
    if (_sedangProses) return;
    FocusScope.of(context).unfocus();
    final form = context.read<FormPengeluaranViewModel>();
    final vm = context.read<PengeluaranViewModel>();
    final data = form.validasi();
    if (data == null) return;
    setState(() => _sedangProses = true);
    final ok = await vm.simpan(data);
    if (!mounted) return;
    if (!ok) {
      setState(() => _sedangProses = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Gagal menyimpan transaksi. Coba lagi.'),
      ));
      return;
    }

    // Edit tetap kembali ke Detail agar alur KAN-29 tidak berubah.
    if (form.id != null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Perubahan tersimpan.'),
      ));
      Navigator.pop(context, true);
      return;
    }

    // A06 hanya muncul setelah operasi penyimpanan berhasil. Tombol kembali
    // dari konfirmasi tidak membuka ulang form yang sudah disimpan.
    final tujuan = await Navigator.of(context).push<TujuanSetelahSimpan>(
      MaterialPageRoute(builder: (_) => BerhasilMenyimpanPage(data: data)),
    );
    if (!mounted) return;
    widget.onTujuan?.call(tujuan ?? TujuanSetelahSimpan.beranda);
    Navigator.pop(context, true);
  }

  /// Memilih tanggal transaksi tanpa mengubah jam dan menit sebelumnya.
  Future<void> _pilihTanggal(FormPengeluaranViewModel form) async {
    // Batas kalender menggunakan tanggal lokal perangkat saat dibuka.
    final hariIni = DateUtils.dateOnly(DateTime.now());
    final tanggalAwal = DateUtils.dateOnly(form.tanggal);
    final batasAwal = DateTime(2000);
    // Transaksi lama yang terlanjur bertanggal masa depan tetap dapat diedit.
    // Pembatasan initialDate mencegah assertion error pada date picker.
    final d = await pilihTanggalJajanji(
      context,
      initialDate: tanggalAwal.isAfter(hariIni)
          ? hariIni
          : (tanggalAwal.isBefore(batasAwal) ? batasAwal : tanggalAwal),
      firstDate: batasAwal,
      lastDate: hariIni,
    );
    if (d != null && mounted) {
      form.pilihTanggal(DateTime(
        d.year,
        d.month,
        d.day,
        form.tanggal.hour,
        form.tanggal.minute,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final form = context.watch<FormPengeluaranViewModel>();
    final vm = context.watch<PengeluaranViewModel>();
    final edit = form.id != null;
    final sibuk = vm.menyimpan || _sedangProses;
    return Latar(
        child: Scaffold(
      appBar:
          AppBar(title: Text(edit ? 'Edit Pengeluaran' : 'Tambah Pengeluaran')),
      body: SafeArea(
          child: AbsorbPointer(
        absorbing: sibuk,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          Panel(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                const _Label('Nominal pengeluaran'),
                // Format hanya untuk tampilan; nominal numerik diproses ViewModel.
                TextFormField(
                  initialValue: NominalInputFormatter.format(form.nominal),
                  style: const TextStyle(
                      color: ink, fontSize: 24, fontWeight: FontWeight.w800),
                  keyboardType: TextInputType.number,
                  inputFormatters: [NominalInputFormatter()],
                  decoration: InputDecoration(
                    prefixText: 'Rp ',
                    prefixStyle: const TextStyle(color: ink),
                    hintText: '0',
                    errorText: form.errorNominal,
                    errorMaxLines: 3,
                    errorStyle: const TextStyle(color: _merah, fontSize: 12),
                  ),
                  onChanged: (v) => form.nominal = v,
                ),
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
                                              fontSize: 12, color: ink))),
                                ]),
                          ))
                      .toList(),
                ),
                // A05: pesan kesalahan tampil tepat setelah kelompok kategori.
                if (form.errorKategori != null)
                  _PesanValidasi(form.errorKategori!),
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
                  // Enter menutup keyboard, bukan memanggil fungsi penyimpanan.
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
                ),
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
                                        vertical: 14, horizontal: 6),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                              m == Pembayaran.tunai
                                                  ? Icons.payments_outlined
                                                  : Icons.qr_code,
                                              color: ink,
                                              size: 18),
                                          const SizedBox(width: 5),
                                          Flexible(
                                              child: Text(m.label,
                                                  style: const TextStyle(
                                                      color: ink))),
                                        ])),
                              ),
                            )))
                        .toList()),
                if (form.errorMetode != null) _PesanValidasi(form.errorMetode!),
                const SizedBox(height: 18),
                const _Label('Tanggal (otomatis)'),
                _Pilihan(
                    aktif: false,
                    onTap: () => _pilihTanggal(form),
                    child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(children: [
                          Expanded(
                              child: Text(tanggalLabel(form.tanggal),
                                  style: const TextStyle(color: ink))),
                          const Icon(Icons.calendar_today_outlined,
                              color: ink, size: 18),
                        ]))),
                if (form.errorTanggal != null)
                  _PesanValidasi(form.errorTanggal!),
              ])),
          const SizedBox(height: 12),
          const Text('Data disimpan lokal, tanpa internet.',
              textAlign: TextAlign.center,
              style: TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 24),
          TombolUtama(
            teks: sibuk
                ? 'Menyimpan...'
                : edit
                    ? 'Simpan Perubahan'
                    : 'Simpan Pengeluaran',
            icon: Icons.check,
            onPressed: sibuk ? null : _simpan,
          ),
        ]),
      )),
    ));
  }
}

/// Label field dengan gaya seragam pada panel mint.
class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: Text(text,
            style: const TextStyle(color: ink, fontWeight: FontWeight.w700)),
      );
}

/// Pesan validasi inline agar pengguna menemukan sumber kesalahan.
class _PesanValidasi extends StatelessWidget {
  const _PesanValidasi(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(text,
            style: const TextStyle(color: Color(0xFFAD3038), fontSize: 12)),
      );
}

/// Komponen pilihan kategori, metode, dan tanggal sesuai tema Jajanji.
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
              border: Border.all(color: aktif ? ink : const Color(0xFFB7D8C3)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: child,
          ),
        ),
      );
}
