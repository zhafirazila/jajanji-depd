import '../widgets/pengingat_panel.dart';
import '../services/pengingat_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/format.dart';
import '../core/tema.dart';
import '../models/pengeluaran.dart';
import '../viewmodels/pengeluaran_viewmodel.dart';
import '../viewmodels/preferensi_viewmodel.dart';
import '../widgets/komponen.dart';
import '../widgets/dialog_jajanji.dart';
import 'form_pengeluaran.dart';
import 'berhasil_menyimpan.dart';
import 'detail.dart';
import 'onboarding.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  bool _membukaDariNotifikasi = false;
  final _permintaan = AndroidPengingatService.instance.permintaanCatat;

  @override
  void initState() {
    super.initState();
    _permintaan.addListener(_cekNotifikasi);
    _cekNotifikasi();
  }

  @override
  void dispose() {
    _permintaan.removeListener(_cekNotifikasi);
    super.dispose();
  }

  void _cekNotifikasi() {
    if (!_permintaan.value || _membukaDariNotifikasi) return;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || !_permintaan.value || _membukaDariNotifikasi) return;
      _permintaan.value = false;
      // Do not discard an existing form or unsaved input.
      Route<dynamic>? atas;
      Navigator.of(context).popUntil((route) {
        atas = route;
        return true;
      });
      if (atas?.settings.name == 'tambah_pengeluaran' ||
          atas?.settings.name == 'edit_pengeluaran') {
        return;
      }
      _membukaDariNotifikasi = true;
      try {
        await bukaForm(context, onTujuan: _pilihTujuan);
      } finally {
        _membukaDariNotifikasi = false;
        if (mounted) _cekNotifikasi();
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  /// Beralih tab setelah A06 tanpa membuat MainShell baru.
  void _pilihTujuan(TujuanSetelahSimpan tujuan) {
    if (!mounted) return;
    setState(() => tab = tujuan == TujuanSetelahSimpan.riwayat ? 1 : 0);
  }

  @override
  Widget build(BuildContext context) => Latar(
      child: Scaffold(
          body: SafeArea(
              child: IndexedStack(index: tab, children: [
            BerandaPage(
                lihatSemua: () => setState(() => tab = 1),
                onTujuan: _pilihTujuan),
            RiwayatPage(onTujuan: _pilihTujuan),
            const RekapPage(),
            const PengaturanPage()
          ])),
          bottomNavigationBar: NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: (v) => setState(() => tab = v),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.home_outlined), label: 'Beranda'),
                NavigationDestination(
                    icon: Icon(Icons.receipt_long_outlined), label: 'Riwayat'),
                NavigationDestination(
                    icon: Icon(Icons.bar_chart), label: 'Rekap'),
                NavigationDestination(
                    icon: Icon(Icons.settings_outlined), label: 'Pengaturan')
              ])));
}

Widget? statusData(PengeluaranViewModel vm) {
  if (vm.loading) {
    return const Center(
        child: Padding(
            padding: EdgeInsets.all(32), child: CircularProgressIndicator()));
  }
  if (vm.error != null) {
    return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text(vm.error!),
      TextButton(onPressed: vm.muat, child: const Text('Coba lagi'))
    ]));
  }
  return null;
}

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key, required this.lihatSemua, this.onTujuan});
  final VoidCallback lihatSemua;

  /// Mengarahkan hasil penyimpanan ke tab yang dipilih pengguna.
  final ValueChanged<TujuanSetelahSimpan>? onTujuan;
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PengeluaranViewModel>();
    final nama = context.watch<PreferensiViewModel>().nama ?? '';
    final periode = vm.periode(DateTime.now());
    final status = statusData(vm);
    return ListView(padding: const EdgeInsets.all(16), children: [
      Row(children: [
        CircleAvatar(
            backgroundColor: lime,
            child: Text(
                nama.isEmpty ? 'J' : nama.characters.first.toUpperCase(),
                style:
                    const TextStyle(color: ink, fontWeight: FontWeight.bold))),
        const SizedBox(width: 10),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Selamat datang',
              style: TextStyle(color: muted, fontSize: 12)),
          Text('Halo, $nama!',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800))
        ])),
        IconButton(
            tooltip: 'Pengingat Pencatatan',
            icon: const Icon(Icons.notifications_outlined, color: lime),
            onPressed: () => bukaPengingat(context)),
      ]),
      const SizedBox(height: 20),
      if (status != null)
        status
      else ...[
        TotalCard(
            label: 'Total Pengeluaran Bulan Ini',
            total: vm.total(periode),
            keterangan: '${periode.length} transaksi'),
        const SizedBox(height: 16),
        TombolUtama(
            teks: 'Tambah Pengeluaran',
            icon: Icons.add_circle_outline,
            onPressed: () => bukaForm(context, onTujuan: onTujuan)),
        const SizedBox(height: 16),
        Panel(
            child: Column(children: [
          Row(children: [
            const Expanded(
                child: Text('Transaksi Terakhir',
                    style: TextStyle(
                        color: ink,
                        fontSize: 17,
                        fontWeight: FontWeight.w800))),
            TextButton(
                onPressed: lihatSemua,
                child: const Text('Lihat Semua', style: TextStyle(color: ink)))
          ]),
          if (vm.data.isEmpty)
            Kosong(
                teks: 'Belum ada catatan',
                onTap: () => bukaForm(context, onTujuan: onTujuan))
          else
            ...vm.data.take(5).map((p) =>
                BarisTransaksi(data: p, onTap: () => bukaDetail(context, p)))
        ]))
      ],
      const SizedBox(height: 16),
      const Text('Data pengeluaran tersimpan di perangkatmu.',
          textAlign: TextAlign.center,
          style: TextStyle(color: muted, fontSize: 12))
    ]);
  }
}

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key, this.onTujuan});

  /// Callback tab untuk pencatatan pertama dari Riwayat kosong.
  final ValueChanged<TujuanSetelahSimpan>? onTujuan;
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PengeluaranViewModel>();
    final groups = <String, List<Pengeluaran>>{};
    for (final p in vm.data) {
      groups.putIfAbsent(tanggalLabel(p.tanggal), () => []).add(p);
    }
    final status = statusData(vm);
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Riwayat Pengeluaran',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('Ketuk transaksi untuk melihat detail',
          style: TextStyle(color: muted)),
      const SizedBox(height: 16),
      if (status != null)
        status
      else if (groups.isEmpty)
        Panel(
            child: Kosong(
                teks: 'Belum ada transaksi',
                onTap: () => bukaForm(context, onTujuan: onTujuan)))
      else
        ...groups.entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Panel(
                child: Column(children: [
              Row(children: [
                Expanded(
                    child: Text(e.key,
                        style: const TextStyle(color: ink, fontSize: 12))),
                Text('Total: ${rupiah(vm.total(e.value))}',
                    style: const TextStyle(
                        color: ink, fontWeight: FontWeight.bold, fontSize: 12))
              ]),
              const Divider(color: Color(0xFFB7D8C3)),
              ...e.value.map((p) =>
                  BarisTransaksi(data: p, onTap: () => bukaDetail(context, p)))
            ]))))
    ]);
  }
}

class RekapPage extends StatefulWidget {
  const RekapPage({super.key});
  @override
  State<RekapPage> createState() => _RekapPageState();
}

class _RekapPageState extends State<RekapPage> {
  DateTime bulan = DateTime(DateTime.now().year, DateTime.now().month);
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PengeluaranViewModel>();
    final data = vm.periode(bulan);
    final total = vm.total(data);
    final entries = vm.perKategori(data).entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final status = statusData(vm);
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Rekap Pengeluaran',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      Align(
          alignment: Alignment.centerRight,
          child: OutlinedButton.icon(
              icon: const Icon(Icons.calendar_month_outlined),
              label: Text(bulanLabel(bulan)),
              onPressed: () async {
                final d = await pilihPeriodeJajanji(context, awal: bulan);
                if (d != null && mounted) setState(() => bulan = d);
              })),
      const SizedBox(height: 12),
      if (status != null)
        status
      else ...[
        TotalCard(
            label: 'Total Pengeluaran · ${bulanLabel(bulan)}',
            total: total,
            keterangan: 'Ringkasan transaksi yang dicatat'),
        const SizedBox(height: 12),
        Row(
            children: Pembayaran.values
                .map((m) => Expanded(
                    child: Padding(
                        padding: const EdgeInsets.all(3),
                        child: Panel(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text(m.label, style: const TextStyle(color: ink)),
                              FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                      rupiah(vm.total(
                                          data.where((p) => p.metode == m))),
                                      style: const TextStyle(
                                          color: ink,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800)))
                            ])))))
                .toList()),
        const SizedBox(height: 12),
        Panel(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Berdasarkan Kategori',
              style: TextStyle(
                  color: ink, fontSize: 17, fontWeight: FontWeight.w800)),
          if (entries.isEmpty)
            const SizedBox(
              width: double.infinity,
              child: Kosong(
                teks: 'Belum ada pengeluaran pada bulan ini',
              ),
            )
          else
            ...entries.map((e) => Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Row(children: [
                  IkonKategori(e.key, size: 32),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Column(children: [
                    Row(children: [
                      Expanded(
                          child: Text(e.key.label,
                              style: const TextStyle(
                                  color: ink, fontWeight: FontWeight.bold))),
                      Text(rupiah(e.value), style: const TextStyle(color: ink))
                    ]),
                    const SizedBox(height: 6),
                    Row(children: [
                      Expanded(
                          child: LinearProgressIndicator(
                              value: total == 0 ? 0 : e.value / total,
                              backgroundColor: const Color(0xFFB5D9C1),
                              color: emerald)),
                      const SizedBox(width: 8),
                      Text(
                          '${total == 0 ? 0 : (e.value / total * 100).round()}%',
                          style: const TextStyle(color: ink, fontSize: 12))
                    ])
                  ]))
                ])))
        ]))
      ]
    ]);
  }
}

class PengaturanPage extends StatelessWidget {
  const PengaturanPage({super.key});
  @override
  Widget build(BuildContext context) {
    final nama = context.watch<PreferensiViewModel>().nama ?? '';
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Pengaturan',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 20),
      Row(children: [
        const CircleAvatar(
            backgroundColor: lime, child: Icon(Icons.person, color: ink)),
        const SizedBox(width: 10),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(nama,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text('Pengguna Jajanji',
              style: TextStyle(color: muted, fontSize: 12)),
        ]))
      ]),
      const SizedBox(height: 20),
      const Text('PREFERENSI & INFORMASI',
          style: TextStyle(color: muted, fontSize: 12)),
      const SizedBox(height: 8),
      Panel(
          child: Column(children: [
        ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.person_outline, color: ink),
            title: const Text('Nama Panggilan',
                style: TextStyle(color: ink, fontWeight: FontWeight.bold)),
            subtitle: Text(nama, style: const TextStyle(color: ink)),
            trailing: const Icon(Icons.chevron_right, color: ink),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const NamaPage(edit: true)))),
        const Divider(color: Color(0xFFB7D8C3)),
        ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.notifications_outlined, color: ink),
            title: const Text('Pengingat Pencatatan',
                style: TextStyle(color: ink, fontWeight: FontWeight.bold)),
            subtitle:
                const Text('Atur jadwal catatan', style: TextStyle(color: ink)),
            trailing: const Icon(Icons.chevron_right, color: ink),
            onTap: () => bukaPengingat(context)),
        const Divider(color: Color(0xFFB7D8C3)),
        const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.verified_user_outlined, color: ink),
            title: Text('Penyimpanan Lokal',
                style: TextStyle(color: ink, fontWeight: FontWeight.bold)),
            subtitle: Text('Data tersimpan di perangkat',
                style: TextStyle(color: ink))),
        const Divider(color: Color(0xFFB7D8C3)),
        const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.info_outline, color: ink),
            title: Text('Tentang Jajanji',
                style: TextStyle(color: ink, fontWeight: FontWeight.bold)),
            subtitle:
                Text('Versi pengembangan 0.1.0', style: TextStyle(color: ink)))
      ])),
      const SizedBox(height: 12),
      const Text('Data tersimpan pada perangkat ini.',
          textAlign: TextAlign.center,
          style: TextStyle(color: muted, fontSize: 12)),
    ]);
  }
}
