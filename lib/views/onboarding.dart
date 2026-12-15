import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/tema.dart';
import '../viewmodels/preferensi_viewmodel.dart';
import '../widgets/komponen.dart';

/// Layout onboarding responsif: konten dan tombol dipisahkan secara vertikal.
/// Saat layar cukup tinggi, footer berada di bawah safe area. Saat font besar
/// atau keyboard terbuka, seluruh halaman tetap dapat digulir tanpa overflow.
class _LayoutOnboarding extends StatelessWidget {
  const _LayoutOnboarding({
    required this.konten,
    required this.footer,
    required this.padding,
    this.centerContent = false,
  });

  final Widget konten;
  final Widget footer;
  final EdgeInsets padding;

  /// Menyeimbangkan ruang kosong sebelum dan sesudah konten Welcome.
  /// Halaman Kenalan Dulu tetap menggunakan susunan sebelumnya.
  final bool centerContent;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: padding,
              child: Column(
                // Footer selalu berada di bawah saat tinggi layar mencukupi.
                // Untuk Welcome, anak kosong di awal membagi ruang sisa
                // secara merata sebelum dan sesudah kelompok konten utama.
                // Tidak memakai Spacer/Expanded vertikal pada area scroll.
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (centerContent) const SizedBox.shrink(),
                  konten,
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: footer,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A01 — Welcome, pengenalan manfaat Jajanji tanpa akun.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Latar(
      child: Scaffold(
        body: SafeArea(
          child: _LayoutOnboarding(
            padding: const EdgeInsets.all(24),
            centerContent: true,
            konten: Column(
              children: [
                // Identitas visual dikelompokkan, tanpa jarak atas tetap.
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(
                      colors: [lime, Color(0xFF54CA6B)],
                    ),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: ink,
                    size: 52,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'jajanji.',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 40),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Jajan, lalu janji\nmencatat.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Catat pengeluaran tunai maupun digital dengan cepat, sederhana, dan praktis.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 14),
                ),
                const SizedBox(height: 26),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Benefit(Icons.auto_awesome, 'Mudah digunakan'),
                    _Benefit(Icons.wifi_off, 'Bisa offline'),
                    _Benefit(Icons.verified_user_outlined, 'Data tersimpan'),
                  ],
                ),
              ],
            ),
            footer: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TombolUtama(
                  teks: 'Mulai Mencatat',
                  icon: Icons.arrow_forward,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const NamaPage()),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Tanpa akun. Tanpa koneksi internet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Satu manfaat aplikasi dengan ikon dan label yang mengikuti ukuran layar.
class _Benefit extends StatelessWidget {
  const _Benefit(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Flexible(
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: emerald,
              child: Icon(icon, color: lime),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted, fontSize: 11),
            ),
          ],
        ),
      );
}

/// A02 — Pengenalan nama panggilan; juga dipakai oleh fitur ubah nama.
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
      text: widget.edit ? context.read<PreferensiViewModel>().nama : '',
    );
  }

  @override
  void dispose() {
    _nama.dispose();
    super.dispose();
  }

  /// Validasi tetap menggunakan Form dan penyimpanan melalui ViewModel.
  /// Alur penyimpanan serta navigasi asli tidak diubah oleh revisi layout.
  Future<void> _simpanNama(PreferensiViewModel vm) async {
    if (!_form.currentState!.validate()) return;
    final ok = await vm.simpanNama(_nama.text);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama gagal disimpan.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PreferensiViewModel>();
    final konten = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),
        const Center(child: Icon(Icons.person_outline, size: 80, color: lime)),
        const SizedBox(height: 28),
        Text(
          widget.edit ? 'Ubah nama panggilan' : 'Boleh tahu nama panggilanmu?',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Nama hanya disimpan pada perangkat ini.',
          textAlign: TextAlign.center,
          style: TextStyle(color: muted),
        ),
        const SizedBox(height: 30),
        Form(
          key: _form,
          child: TextFormField(
            controller: _nama,
            maxLength: 40,
            style: const TextStyle(color: ink),
            decoration: const InputDecoration(
              hintText: 'Nama panggilan',
              counterStyle: TextStyle(color: muted),
            ),
            validator: (v) => v == null || v.trim().isEmpty
                ? 'Nama tidak boleh kosong'
                : null,
          ),
        ),
      ],
    );
    final tombol = TombolUtama(
      teks: widget.edit ? 'Simpan Nama' : 'Lanjut ke Beranda',
      icon: widget.edit ? null : Icons.arrow_forward,
      onPressed: vm.menyimpan ? null : () => _simpanNama(vm),
    );

    return Latar(
      child: Scaffold(
        appBar: AppBar(title: Text(widget.edit ? 'Ubah Nama' : 'Kenalan Dulu')),
        body: SafeArea(
          // Mode ubah nama mempertahankan susunan form biasa. Footer bawah
          // khusus onboarding, agar perubahan ini tidak meluas ke backlog lain.
          child: widget.edit
              ? _LayoutOnboarding(
                  padding: const EdgeInsets.all(20),
                  konten: konten,
                  footer: tombol,
                )
              : _LayoutOnboarding(
                  padding: const EdgeInsets.all(20),
                  konten: konten,
                  footer: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      tombol,
                      const SizedBox(height: 10),
                      const Text(
                        'Tidak perlu registrasi atau login.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
