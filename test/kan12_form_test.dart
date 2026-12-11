import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jajanji/core/nominal_input_formatter.dart';
import 'package:jajanji/models/pengeluaran.dart' hide NominalInputFormatter;
import 'package:jajanji/viewmodels/form_pengeluaran_viewmodel.dart';

/// Unit test KAN-12: format tampilan, konversi nilai dan validasi form.
void main() {
  group('Formatter nominal', () {
    final formatter = NominalInputFormatter();
    TextEditingValue input(String text, int offset) => TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: offset),
        );
    test('Pemisah ribuan dan paste nominal', () {
      expect(NominalInputFormatter.format('Rp 50000'), '50.000');
      expect(NominalInputFormatter.format(''), '');
      final hasil =
          formatter.formatEditUpdate(input('', 0), input('250000', 6));
      expect(hasil.text, '250.000');
      expect(hasil.selection.end, 7);
    });
    test('Backspace pada pemisah ribuan tetap menghapus digit', () {
      final hasil =
          formatter.formatEditUpdate(input('50.000', 3), input('50000', 2));
      expect(hasil.text, '5.000');
      expect(hasil.selection.end, 1);
    });
    test('Batas 12 digit tidak menghitung tanda titik', () {
      final lama = input('999.999.999.999', 15);
      expect(formatter.formatEditUpdate(lama, input('999.999.999.9999', 16)),
          lama);
    });
  });
  group('Validasi form', () {
    test('Nominal kosong, kategori dan metode memiliki pesan masing-masing',
        () {
      final form = FormPengeluaranViewModel(null);
      addTearDown(form.dispose);
      expect(form.validasi(), isNull);
      expect(form.errorNominal, 'Masukkan nominal pengeluaran.');
      expect(form.errorKategori, isNotNull);
      expect(form.errorMetode, isNotNull);
      form.nominal = '0';
      expect(form.validasi(), isNull);
      expect(form.errorNominal, 'Masukkan nominal lebih dari Rp0.');
    });
    test('Nominal berformat ribuan disimpan sebagai integer', () {
      final form = FormPengeluaranViewModel(null);
      addTearDown(form.dispose);
      form.nominal = '50.000';
      form.pilihKategori(Kategori.makanan);
      form.pilihMetode(Pembayaran.tunai);
      expect(form.validasi()?.nominal, 50000);
      expect(form.error, isNull);
    });
    test('Tanggal masa depan ditolak dan tanggal hari ini diterima', () {
      final form = FormPengeluaranViewModel(null);
      addTearDown(form.dispose);
      final sekarang = DateTime.now();
      form.nominal = '50.000';
      form.pilihKategori(Kategori.makanan);
      form.pilihMetode(Pembayaran.tunai);
      // Konstruktor kalender menghindari ketergantungan pada tanggal tetap.
      form.pilihTanggal(
          DateTime(sekarang.year, sekarang.month, sekarang.day + 1));
      expect(form.validasi(), isNull);
      expect(form.errorTanggal,
          'Tanggal pengeluaran tidak boleh melebihi hari ini.');
      form.pilihTanggal(sekarang);
      expect(form.validasi(), isNotNull);
      expect(form.errorTanggal, isNull);
      form.pilihTanggal(
          DateTime(sekarang.year, sekarang.month, sekarang.day - 1));
      expect(form.validasi(), isNotNull);
    });
    test('Form edit mempertahankan ID dan data awal', () {
      final awal = Pengeluaran(
          id: 7,
          nominal: 250000,
          kategori: Kategori.tagihan,
          metode: Pembayaran.digital,
          tanggal: DateTime.now(),
          catatan: 'Internet');
      final form = FormPengeluaranViewModel(awal);
      addTearDown(form.dispose);
      expect(NominalInputFormatter.format(form.nominal), '250.000');
      form.nominal = '260.000';
      final hasil = form.validasi()!;
      expect(hasil.id, 7);
      expect(hasil.nominal, 260000);
      expect(hasil.catatan, 'Internet');
      expect(hasil.tanggal, awal.tanggal);
    });
  });
}
