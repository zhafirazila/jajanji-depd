import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/tema.dart';
import '../data/app_database.dart';
import '../models/pengingat.dart';
import '../repositories/pengingat_repository.dart';
import '../services/pengingat_service.dart';
import '../viewmodels/pengingat_viewmodel.dart';
import 'komponen.dart';

Future<void> bukaPengingat(BuildContext context) async {
  await Navigator.of(context).push<void>(MaterialPageRoute(
    builder: (_) => const PengingatPanel(),
  ));
}

class PengingatPanel extends StatelessWidget {
  const PengingatPanel({super.key});
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => PengingatViewModel(
            SqlitePengingatRepository(AppDatabase()), AndroidPengingatService())
          ..muat(),
        child: const _IsiPengingat(),
      );
}

class _IsiPengingat extends StatefulWidget {
  const _IsiPengingat();
  @override
  State<_IsiPengingat> createState() => _IsiPengingatState();
}

class _IsiPengingatState extends State<_IsiPengingat> {
  Pengingat? _draft;
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PengingatViewModel>();
    final data = _draft ?? vm.data;
    final siap = !vm.sibuk && !vm.gagalMuat;
    return Latar(
        child: Scaffold(
      appBar: AppBar(title: const Text('Pengingat Pencatatan')),
      body: SafeArea(
          child: LayoutBuilder(
              builder: (context, batas) => SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                          minHeight:
                              batas.maxHeight > 40 ? batas.maxHeight - 40 : 0),
                      child: IntrinsicHeight(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                            const SizedBox(height: 16),
                            const Center(
                                child: CircleAvatar(
                                    radius: 34,
                                    backgroundColor: Color(0xFF1B5B45),
                                    child: Icon(Icons.notifications_outlined,
                                        size: 36, color: lime))),
                            const SizedBox(height: 20),
                            const Text('Jangan lupa mencatat!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 8),
                            const Text(
                                'Atur pengingat harian sesuai waktu yang nyaman untukmu',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: muted)),
                            const SizedBox(height: 24),
                            if (vm.gagalMuat)
                              Panel(
                                  child: TextButton(
                                      onPressed: vm.sibuk ? null : vm.muat,
                                      child: const Text('Coba lagi',
                                          style: TextStyle(color: ink))))
                            else
                              Panel(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                    SwitchListTile(
                                        contentPadding: EdgeInsets.zero,
                                        title: const Text('Pengingat harian',
                                            style: TextStyle(
                                                color: ink,
                                                fontWeight: FontWeight.bold)),
                                        subtitle: Text(
                                            data.aktif
                                                ? 'Aktif · Notifikasi lokal'
                                                : 'Nonaktif · Notifikasi lokal',
                                            style: const TextStyle(color: ink)),
                                        activeThumbColor: ink,
                                        activeTrackColor: lime,
                                        value: data.aktif,
                                        onChanged: siap
                                            ? (v) => setState(() => _draft =
                                                data.copyWith(aktif: v))
                                            : null),
                                    const Divider(color: Color(0xFFB7D8C3)),
                                    const Text('Waktu pengingat',
                                        style: TextStyle(
                                            color: ink,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    OutlinedButton.icon(
                                        icon: const Icon(Icons.schedule,
                                            color: ink),
                                        label: Text(data.label,
                                            style: const TextStyle(
                                                color: ink,
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold)),
                                        style: OutlinedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFFEAFBEF),
                                            padding: const EdgeInsets.all(14)),
                                        onPressed: !siap
                                            ? null
                                            : () async {
                                                final pilihan = await showTimePicker(
                                                    context: context,
                                                    initialTime: TimeOfDay(
                                                        hour: data.jam,
                                                        minute: data.menit),
                                                    helpText:
                                                        'Pilih jam pengingat',
                                                    cancelText: 'Batal',
                                                    confirmText: 'Terapkan',
                                                    builder: (context, child) =>
                                                        MediaQuery(
                                                            data: MediaQuery.of(
                                                                    context)
                                                                .copyWith(
                                                                    alwaysUse24HourFormat:
                                                                        true),
                                                            child: child!));
                                                if (pilihan != null &&
                                                    mounted) {
                                                  setState(() => _draft =
                                                      data.copyWith(
                                                          jam: pilihan.hour,
                                                          menit:
                                                              pilihan.minute));
                                                }
                                              }),
                                  ])),
                            const SizedBox(height: 12),
                            const DecoratedBox(
                                decoration: BoxDecoration(
                                    color: Color(0xFF1B5B45),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(12))),
                                child: Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Text(
                                        'Notifikasi memerlukan izin perangkat. Kamu bisa mematikannya kapan saja.',
                                        style: TextStyle(color: muted)))),
                            if (vm.sibuk) const LinearProgressIndicator(),
                            if (vm.pesan != null)
                              Padding(
                                  padding: const EdgeInsets.only(top: 12),
                                  child: Text(vm.pesan!,
                                      style: const TextStyle(
                                          color: Color(0xFFFFB4AB)))),
                            const Spacer(),
                            const SizedBox(height: 24),
                            TombolUtama(
                                teks: 'Simpan Pengaturan',
                                icon: Icons.check,
                                onPressed: !siap
                                    ? null
                                    : () async {
                                        await vm.ubah(data);
                                        if (context.mounted &&
                                            vm.pesan == null) {
                                          Navigator.of(context).pop();
                                        }
                                      }),
                          ])),
                    ),
                  ))),
    ));
  }
}
