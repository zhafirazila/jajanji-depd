import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jajanji/widgets/dialog_jajanji.dart';

/// Pengujian kontrak dialog: perubahan hanya dikembalikan setelah konfirmasi.
void main() {
  Future<void> buka(
      WidgetTester tester, Future<void> Function(BuildContext) aksi) async {
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: Builder(
      builder: (context) => TextButton(
          onPressed: () async => aksi(context),
          child: const Text('Buka dialog')),
    ))));
    await tester.tap(find.text('Buka dialog'));
    await tester.pumpAndSettle();
  }

  Future<void> tekan(WidgetTester tester, String teks) async {
    final target = find.widgetWithText(FilledButton, teks);
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('Batal hapus tidak memberikan persetujuan', (tester) async {
    bool? hasil = true;
    await buka(tester, (context) async {
      hasil = await konfirmasiHapusJajanji(context, nominal: 10000);
    });
    expect(find.text('Rp10.000'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Batal'));
    await tester.pumpAndSettle();
    expect(hasil, isNull);
  });
  testWidgets('Konfirmasi hapus mengembalikan true', (tester) async {
    bool? hasil;
    await buka(tester, (context) async {
      hasil = await konfirmasiHapusJajanji(context, nominal: 10000);
    });
    await tekan(tester, 'Hapus');
    expect(hasil, isTrue);
  });
  testWidgets('Periode berubah hanya setelah Terapkan', (tester) async {
    DateTime? hasil;
    await buka(tester, (context) async {
      hasil = await pilihPeriodeJajanji(context,
          awal: DateTime(2026, 12), sekarang: DateTime(2026, 12, 13));
    });
    await tekan(tester, 'Nov');
    expect(hasil, isNull);
    await tekan(tester, 'Terapkan');
    expect(hasil, DateTime(2026, 11));
  });
  testWidgets('Periode mendatang dinonaktifkan dan pilihan awal dibatasi',
      (tester) async {
    DateTime? hasil;
    await buka(tester, (context) async {
      hasil = await pilihPeriodeJajanji(context,
          awal: DateTime(2030, 12), sekarang: DateTime(2026, 2, 10));
    });
    final dropdown =
        tester.widget<DropdownButton<int>>(find.byType(DropdownButton<int>));
    expect(dropdown.value, 2026);
    expect(dropdown.items!.any((item) => item.value! > 2026), isFalse);
    expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Mar'))
            .onPressed,
        isNull);
    expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Feb'))
            .onPressed,
        isNotNull);
    await tekan(tester, 'Terapkan');
    expect(hasil, DateTime(2026, 2));
  });
  testWidgets(
      'Bulan lampau tersedia dan kembali ke tahun berjalan membatasi bulan',
      (tester) async {
    DateTime? hasil;
    await buka(tester, (context) async {
      hasil = await pilihPeriodeJajanji(context,
          awal: DateTime(2025, 12), sekarang: DateTime(2026, 2, 10));
    });
    expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Des'))
            .onPressed,
        isNotNull);
    // Uji kontrak pilihan tahun tanpa bergantung pada posisi menu dropdown
    // yang dapat berada di luar viewport pengujian.
    final dropdown = tester.widget<DropdownButton<int>>(
      find.byType(DropdownButton<int>),
    );
    expect(dropdown.value, 2025);
    expect(dropdown.items!.any((item) => item.value == 2026), isTrue);
    expect(dropdown.onChanged, isNotNull);
    dropdown.onChanged!(2026);
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<DropdownButton<int>>(
              find.byType(DropdownButton<int>),
            )
            .value,
        2026);
    expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Des'))
            .onPressed,
        isNull);
    await tekan(tester, 'Terapkan');
    expect(hasil, DateTime(2026, 2));
  });
  testWidgets('Tanggal masa depan nonaktif dan tanggal lama bisa dipilih',
      (tester) async {
    DateTime? hasil;
    await buka(tester, (context) async {
      hasil = await pilihTanggalJajanji(context,
          initialDate: DateTime(2026, 12, 13),
          firstDate: DateTime(2000),
          lastDate: DateTime(2026, 12, 13));
    });
    final besok = find.widgetWithText(TextButton, '14');
    expect(tester.widget<TextButton>(besok).onPressed, isNull);
    final kemarin = find.widgetWithText(TextButton, '12');
    await tester.ensureVisible(kemarin);
    await tester.tap(kemarin);
    await tester.pumpAndSettle();
    await tekan(tester, 'Pilih');
    expect(hasil, DateTime(2026, 12, 12));
  });
}
