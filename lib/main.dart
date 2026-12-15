import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/tema.dart';
import 'services/pengingat_service.dart';
import 'data/app_database.dart';
import 'repositories/sqlite_pengeluaran_repository.dart';
import 'repositories/preferensi_repository.dart';
import 'viewmodels/pengeluaran_viewmodel.dart';
import 'viewmodels/preferensi_viewmodel.dart';
import 'views/onboarding.dart';
import 'views/main_shell.dart';
import 'widgets/komponen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await AndroidPengingatService.instance.mulai();
  } catch (e) {
    debugPrint('Inisialisasi pengingat: $e');
  }
  final database = AppDatabase();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
        create: (_) =>
            PengeluaranViewModel(SqlitePengeluaranRepository(database))
              ..muat()),
    ChangeNotifierProvider(
        create: (_) =>
            PreferensiViewModel(SqlitePreferensiRepository(database))..muat()),
  ], child: const JajanjiApp()));
}

class JajanjiApp extends StatelessWidget {
  const JajanjiApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
      title: 'Jajanji',
      debugShowCheckedModeBanner: false,
      theme: temaJajanji(),
      home: const Gerbang());
}

class Gerbang extends StatelessWidget {
  const Gerbang({super.key});
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PreferensiViewModel>();
    if (vm.loading) {
      return const Latar(
          child: Scaffold(body: Center(child: CircularProgressIndicator())));
    }
    if (vm.error != null) {
      return Latar(
          child: Scaffold(
              body: Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(vm.error!),
        TextButton(onPressed: vm.muat, child: const Text('Coba lagi'))
      ]))));
    }
    return vm.nama == null ? const WelcomePage() : const MainShell();
  }
}
