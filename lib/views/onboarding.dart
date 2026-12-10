import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/tema.dart';
import '../viewmodels/preferensi_viewmodel.dart';
import '../widgets/komponen.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  @override
  Widget build(BuildContext context) => Latar(
      child: Scaffold(
          body: SafeArea(
              child: LayoutBuilder(
                  builder: (context, c) => SingleChildScrollView(
                      child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: c.maxHeight),
                          child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(children: [
                                      const SizedBox(height: 28),
                                      Container(
                                          width: 110,
                                          height: 110,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              gradient: const LinearGradient(
                                                  colors: [
                                                    lime,
                                                    Color(0xFF54CA6B)
                                                  ])),
                                          child: const Icon(
                                              Icons
                                                  .account_balance_wallet_outlined,
                                              color: ink,
                                              size: 58)),
                                      const SizedBox(height: 26),
                                      const Text('jajanji.',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 42)),
                                      const SizedBox(height: 20),
                                      const Text('Jajan, lalu janji mencatat.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontSize: 26,
                                              fontWeight: FontWeight.w800)),
                                      const SizedBox(height: 12),
                                      const Text(
                                          'Catat pengeluaran tunai maupun digital dengan cepat, sederhana, dan praktis.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: muted)),
                                      const SizedBox(height: 30),
                                      const Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            _Benefit(Icons.auto_awesome,
                                                'Mudah digunakan'),
                                            _Benefit(
                                                Icons.wifi_off, 'Bisa offline'),
                                            _Benefit(
                                                Icons.verified_user_outlined,
                                                'Data tersimpan')
                                          ])
                                    ]),
                                    Column(children: [
                                      const SizedBox(height: 32),
                                      TombolUtama(
                                          teks: 'Mulai Mencatat',
                                          icon: Icons.arrow_forward,
                                          onPressed: () => Navigator.of(context)
                                              .push(MaterialPageRoute(
                                                  builder: (_) =>
                                                      const NamaPage()))),
                                      const SizedBox(height: 10),
                                      const Text(
                                          'Tanpa akun. Tanpa koneksi internet.',
                                          style: TextStyle(
                                              color: muted, fontSize: 12))
                                    ])
                                  ]))))))));
}

class _Benefit extends StatelessWidget {
  const _Benefit(this.icon, this.label);
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Flexible(
          child: Column(children: [
        CircleAvatar(backgroundColor: emerald, child: Icon(icon, color: lime)),
        const SizedBox(height: 6),
        Text(label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: muted, fontSize: 11))
      ]));
}

class NamaPage extends StatefulWidget {
  const NamaPage({super.key, this.edit = false});
  final bool edit;
  @override
  State<NamaPage> createState() => _NamaPageState();
}

class _NamaPageState extends State<NamaPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _nama;
  @override
  void initState() {
    super.initState();
    _nama = TextEditingController(
        text: widget.edit ? context.read<PreferensiViewModel>().nama : '');
  }

  @override
  void dispose() {
    _nama.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PreferensiViewModel>();
    return Latar(
        child: Scaffold(
            appBar:
                AppBar(title: Text(widget.edit ? 'Ubah Nama' : 'Kenalan Dulu')),
            body: SafeArea(
                child: ListView(padding: const EdgeInsets.all(20), children: [
              const SizedBox(height: 32),
              const Icon(Icons.person_outline, size: 80, color: lime),
              const SizedBox(height: 28),
              Text(
                  widget.edit
                      ? 'Ubah nama panggilan'
                      : 'Boleh tahu nama panggilanmu?',
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              const Text('Nama hanya disimpan pada perangkat ini.',
                  style: TextStyle(color: muted)),
              const SizedBox(height: 30),
              Form(
                  key: _form,
                  child: TextFormField(
                      controller: _nama,
                      maxLength: 40,
                      style: const TextStyle(color: ink),
                      decoration: const InputDecoration(
                          hintText: 'Nama panggilan',
                          counterStyle: TextStyle(color: muted)),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Nama tidak boleh kosong'
                          : null)),
              const SizedBox(height: 20),
              TombolUtama(
                  teks: widget.edit ? 'Simpan Nama' : 'Lanjut ke Beranda',
                  onPressed: vm.menyimpan
                      ? null
                      : () async {
                          if (!_form.currentState!.validate()) return;
                          final ok = await vm.simpanNama(_nama.text);
                          if (!context.mounted) return;
                          if (ok) {
                            Navigator.of(context).pop();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Nama gagal disimpan.')));
                          }
                        })
            ]))));
  }
}
