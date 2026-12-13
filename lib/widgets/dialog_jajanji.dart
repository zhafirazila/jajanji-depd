import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/tema.dart';

const _merah = Color(0xFFAD3038);
const _permukaan = Color(0xFFE3F4E9);
const _bidang = Color(0xFFF0FBF2);
const _sekunder = Color(0xFF355548);

/// Dialog penghapusan hanya mengembalikan keputusan pengguna.
/// Operasi database tetap ditangani oleh ViewModel pemanggil.
Future<bool?> konfirmasiHapusJajanji(BuildContext context,
        {required int nominal}) =>
    showDialog<bool>(
        context: context,
        builder: (context) => _BingkaiDialog(
              judul: 'Hapus transaksi?',
              ikon: Icons.delete_outline,
              bahaya: true,
              isi: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(rupiah(nominal),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: ink, fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                const Text(
                    'Transaksi akan dihapus permanen dan tidak dapat dikembalikan.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: _sekunder,
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
              ]),
              aksi: _AksiDialog(
                  teks: 'Hapus',
                  bahaya: true,
                  onTerima: () => Navigator.pop(context, true)),
            ));

/// Pemilih periode rekap. Pilihan sementara tidak mengubah rekap sebelum diterapkan.
/// Periode maksimal mengikuti bulan berjalan; tahun lampau tetap tersedia.
/// Parameter sekarang opsional untuk pengujian deterministik.
Future<DateTime?> pilihPeriodeJajanji(BuildContext context,
    {required DateTime awal, DateTime? sekarang}) {
  final hariIni = sekarang ?? DateTime.now();
  return showDialog<DateTime>(
      context: context,
      builder: (_) => _PeriodeDialog(
          awal: awal, maksimum: DateTime(hariIni.year, hariIni.month)));
}

/// Kalender lokal tanpa dependensi tambahan. Batas tanggal inklusif dipertahankan.
Future<DateTime?> pilihTanggalJajanji(
  BuildContext context, {
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) =>
    showDialog<DateTime>(
        context: context,
        builder: (_) => _TanggalDialog(
              awal: DateUtils.dateOnly(initialDate),
              minimum: DateUtils.dateOnly(firstDate),
              maksimum: DateUtils.dateOnly(lastDate),
            ));

/// Bingkai bersama dengan area gulir untuk layar pendek dan ukuran font besar.
class _BingkaiDialog extends StatelessWidget {
  const _BingkaiDialog(
      {required this.judul,
      required this.ikon,
      required this.isi,
      required this.aksi,
      this.bahaya = false,
      this.subjudul});
  final String judul;
  final IconData ikon;
  final Widget isi, aksi;
  final bool bahaya;
  final String? subjudul;
  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: _permukaan,
        surfaceTintColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Theme(
            data: ThemeData(
                useMaterial3: true,
                brightness: Brightness.light,
                colorScheme: ColorScheme.fromSeed(
                    seedColor: emerald, brightness: Brightness.light)),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: bahaya ? const Color(0xFFF8D7D7) : mint,
                        shape: BoxShape.circle),
                    child:
                        Icon(ikon, color: bahaya ? _merah : emerald, size: 28)),
                const SizedBox(height: 12),
                Text(judul,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: ink, fontSize: 21, fontWeight: FontWeight.w800)),
                if (subjudul != null) ...[
                  const SizedBox(height: 6),
                  Text(subjudul!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: _sekunder)),
                ],
                const SizedBox(height: 18),
                isi,
                const SizedBox(height: 20),
                aksi,
              ]),
            ),
          ),
        ),
      );
}

/// Tombol aksi simetris. Pada layar sempit atau font besar, tombol disusun
/// vertikal dengan lebar penuh agar label tidak terpotong.
class _AksiDialog extends StatelessWidget {
  const _AksiDialog(
      {required this.teks, required this.onTerima, this.bahaya = false});
  final String teks;
  final VoidCallback onTerima;
  final bool bahaya;
  @override
  Widget build(BuildContext context) {
    final batal = OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: ink,
        side: const BorderSide(color: _sekunder),
        minimumSize: const Size(0, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: () => Navigator.pop(context),
      child: const Text('Batal'),
    );
    final terima = FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: bahaya ? _merah : emerald,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onTerima,
      child: Text(teks),
    );
    return LayoutBuilder(builder: (context, batas) {
      final skala = MediaQuery.textScalerOf(context).scale(14) / 14;
      if (batas.maxWidth < 10 + 2 * (24 + 80 * skala)) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [batal, const SizedBox(height: 8), terima]);
      }
      return Row(children: [
        Expanded(child: batal),
        const SizedBox(width: 10),
        Expanded(child: terima)
      ]);
    });
  }
}

/// Dropdown tahun bersama; menu dibatasi tinggi agar tidak memenuhi layar.
class _Tahun extends StatelessWidget {
  const _Tahun(
      {required this.nilai,
      required this.min,
      required this.max,
      required this.onChanged});
  final int nilai, min, max;
  final ValueChanged<int> onChanged;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
            color: _bidang,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFB5D9C1))),
        child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
          value: nilai,
          isExpanded: true,
          menuMaxHeight: 300,
          dropdownColor: _bidang,
          style: TextStyle(
              color: ink,
              fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize),
          items: [
            for (int y = max; y >= min; y--)
              DropdownMenuItem(value: y, child: Text('$y'))
          ],
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        )),
      );
}

class _PeriodeDialog extends StatefulWidget {
  const _PeriodeDialog({required this.awal, required this.maksimum});
  final DateTime awal, maksimum;
  @override
  State<_PeriodeDialog> createState() => _PeriodeDialogState();
}

class _PeriodeDialogState extends State<_PeriodeDialog> {
  late int tahun = widget.awal.year.clamp(2000, widget.maksimum.year).toInt();
  late int bulan = widget.awal.month.clamp(1, _bulanMaks(tahun)).toInt();

  /// Tahun berjalan hanya mengizinkan bulan yang telah dimulai.
  int _bulanMaks(int y) =>
      y == widget.maksimum.year ? widget.maksimum.month : 12;

  /// Saat kembali ke tahun berjalan, sesuaikan pilihan bulan yang tidak valid.
  void _ubahTahun(int y) {
    setState(() {
      tahun = y;
      bulan = bulan.clamp(1, _bulanMaks(y)).toInt();
    });
  }

  static const singkat = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des'
  ];
  @override
  Widget build(BuildContext context) => _BingkaiDialog(
        judul: 'Pilih periode',
        ikon: Icons.calendar_month_outlined,
        subjudul: 'Tentukan periode rekap pengeluaran.',
        isi: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Tahun',
              style: TextStyle(color: ink, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          _Tahun(
              nilai: tahun,
              min: 2000,
              max: widget.maksimum.year,
              onChanged: _ubahTahun),
          const SizedBox(height: 14),
          const Text('Bulan',
              style: TextStyle(color: ink, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          // Wrap menyesuaikan jumlah kolom ketika teks atau layar berubah.
          LayoutBuilder(builder: (context, ukuran) {
            final skala = MediaQuery.textScalerOf(context).scale(14) / 14;
            final kolom =
                (ukuran.maxWidth / (76 * skala)).floor().clamp(1, 3).toInt();
            final lebar = (ukuran.maxWidth - (kolom - 1) * 8) / kolom;
            return Wrap(spacing: 8, runSpacing: 8, children: [
              for (int i = 0; i < 12; i++)
                SizedBox(
                    width: lebar,
                    child: Semantics(
                        label: bulanId[i],
                        selected: bulan == i + 1,
                        child: FilledButton(
                            style: FilledButton.styleFrom(
                                backgroundColor:
                                    bulan == i + 1 ? emerald : _bidang,
                                foregroundColor:
                                    bulan == i + 1 ? Colors.white : ink,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10))),
                            onPressed: i + 1 <= _bulanMaks(tahun)
                                ? () => setState(() => bulan = i + 1)
                                : null,
                            child: Text(singkat[i])))),
            ]);
          }),
          const SizedBox(height: 16),
          const Text('Periode mendatang tidak dapat dipilih.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _sekunder, fontSize: 12)),
          const SizedBox(height: 12),
          // Ringkasan pilihan terpisah dari grid; belum diterapkan ke rekap.
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFCCE7D6),
              borderRadius: BorderRadius.circular(12),
            ),
            // Ikon dan kedua teks berada pada sumbu tengah panel.
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.event_available_outlined,
                      color: ink, size: 24),
                  const SizedBox(height: 6),
                  const Text('Periode terpilih',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: _sekunder,
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 3),
                  Text(bulanLabel(DateTime(tahun, bulan)),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: ink,
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                ]),
          ),
        ]),
        aksi: _AksiDialog(
            teks: 'Terapkan',
            onTerima: () {
              final pilihan = DateTime(tahun, bulan);
              if (!pilihan.isAfter(widget.maksimum)) {
                Navigator.pop(context, pilihan);
              }
            }),
      );
}

class _TanggalDialog extends StatefulWidget {
  const _TanggalDialog(
      {required this.awal, required this.minimum, required this.maksimum});
  final DateTime awal, minimum, maksimum;
  @override
  State<_TanggalDialog> createState() => _TanggalDialogState();
}

class _TanggalDialogState extends State<_TanggalDialog> {
  late DateTime terpilih = widget.awal;
  late DateTime periode = DateTime(widget.awal.year, widget.awal.month);
  DateTime get bulanMin => DateTime(widget.minimum.year, widget.minimum.month);
  DateTime get bulanMax =>
      DateTime(widget.maksimum.year, widget.maksimum.month);
  bool _valid(DateTime d) =>
      !d.isBefore(widget.minimum) && !d.isAfter(widget.maksimum);

  /// Perpindahan bulan tidak mengubah tanggal terpilih hingga pengguna mengetuk hari.
  void _geser(int langkah) {
    final tujuan = DateTime(periode.year, periode.month + langkah);
    if (!tujuan.isBefore(bulanMin) && !tujuan.isAfter(bulanMax)) {
      setState(() => periode = tujuan);
    }
  }

  void _ubahTahun(int y) {
    var tujuan = DateTime(y, periode.month);
    if (tujuan.isBefore(bulanMin)) tujuan = bulanMin;
    if (tujuan.isAfter(bulanMax)) tujuan = bulanMax;
    setState(() => periode = tujuan);
  }

  @override
  Widget build(BuildContext context) {
    final awalKolom = periode.weekday % 7; // Minggu adalah kolom pertama.
    final jumlahHari = DateUtils.getDaysInMonth(periode.year, periode.month);
    final baris = (awalKolom + jumlahHari + 6) ~/ 7;
    return _BingkaiDialog(
      judul: 'Pilih tanggal',
      ikon: Icons.calendar_today_outlined,
      isi: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: emerald, borderRadius: BorderRadius.circular(14)),
            // Rata tengah mengikuti ringkasan periode dan judul dialog.
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Tanggal transaksi',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: lime)),
                  const SizedBox(height: 4),
                  Text(tanggalLabel(terpilih),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 20)),
                ])),
        const SizedBox(height: 12),
        _Tahun(
            nilai: periode.year,
            min: widget.minimum.year,
            max: widget.maksimum.year,
            onChanged: _ubahTahun),
        Row(children: [
          IconButton(
              tooltip: 'Bulan sebelumnya',
              color: ink,
              onPressed: periode.isAfter(bulanMin) ? () => _geser(-1) : null,
              icon: const Icon(Icons.chevron_left)),
          Expanded(
              child: Text(bulanLabel(periode),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: ink, fontWeight: FontWeight.bold))),
          IconButton(
              tooltip: 'Bulan berikutnya',
              color: ink,
              onPressed: periode.isBefore(bulanMax) ? () => _geser(1) : null,
              icon: const Icon(Icons.chevron_right)),
        ]),
        // Kalender mempertahankan tujuh kolom; gulir horizontal hanya jika layar
        // atau ukuran font terlalu sempit untuk target sentuh yang memadai.
        LayoutBuilder(builder: (context, batas) {
          final skala = MediaQuery.textScalerOf(context).scale(14) / 14;
          final minimumLebar = 7 * (40.0 * skala.clamp(1.0, 2.0));
          final lebar =
              batas.maxWidth < minimumLebar ? minimumLebar : batas.maxWidth;
          return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                  width: lebar,
                  child: Column(children: [
                    Row(children: [
                      for (final hari in [
                        'Min',
                        'Sen',
                        'Sel',
                        'Rab',
                        'Kam',
                        'Jum',
                        'Sab'
                      ])
                        Expanded(
                            child: Text(hari,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: _sekunder,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold)))
                    ]),
                    const SizedBox(height: 6),
                    for (int r = 0; r < baris; r++)
                      Row(children: [
                        for (int c = 0; c < 7; c++)
                          Expanded(
                              child: _selHari(
                                  r * 7 + c - awalKolom + 1, jumlahHari)),
                      ]),
                  ])));
        }),
        const SizedBox(height: 8),
        const Text('Tanggal mendatang tidak dapat dipilih.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _sekunder, fontSize: 12)),
      ]),
      aksi: _AksiDialog(
          teks: 'Pilih', onTerima: () => Navigator.pop(context, terpilih)),
    );
  }

  Widget _selHari(int hari, int jumlah) {
    if (hari < 1 || hari > jumlah) return const SizedBox(height: 44);
    final d = DateTime(periode.year, periode.month, hari);
    final aktif = _valid(d);
    final dipilih = DateUtils.isSameDay(d, terpilih);
    return Semantics(
        label: tanggalLabel(d),
        selected: dipilih,
        child: TextButton(
            style: TextButton.styleFrom(
                minimumSize: const Size(0, 44),
                padding: const EdgeInsets.symmetric(vertical: 8),
                backgroundColor: dipilih ? emerald : Colors.transparent,
                foregroundColor: dipilih ? Colors.white : ink,
                disabledForegroundColor: const Color(0xFF82978A),
                shape: const CircleBorder()),
            onPressed: aktif ? () => setState(() => terpilih = d) : null,
            child: Text('$hari')));
  }
}
