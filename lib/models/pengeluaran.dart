import 'package:flutter/services.dart';

enum Kategori {
  makanan('Makanan'),
  jajan('Jajan'),
  transportasi('Transportasi'),
  belanja('Belanja'),
  hiburan('Hiburan'),
  tagihan('Tagihan'),
  lainnya('Lainnya');

  const Kategori(this.label);
  final String label;
}

enum Pembayaran {
  tunai('Tunai'),
  digital('Digital');

  const Pembayaran(this.label);
  final String label;
}

/// Nominal selalu berupa bilangan bulat rupiah, bukan angka pecahan.
class Pengeluaran {
  const Pengeluaran(
      {this.id,
      required this.nominal,
      required this.kategori,
      required this.metode,
      required this.tanggal,
      this.catatan = ''});
  final int? id;
  final int nominal;
  final Kategori kategori;
  final Pembayaran metode;
  final DateTime tanggal;
  final String catatan;

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'nominal': nominal,
        'kategori': kategori.name,
        'metode': metode.name,
        'tanggal': tanggal.millisecondsSinceEpoch,
        'catatan': catatan,
      };
  factory Pengeluaran.fromMap(Map<String, Object?> row) => Pengeluaran(
        id: row['id'] as int,
        nominal: row['nominal'] as int,
        kategori: Kategori.values.byName(row['kategori'] as String),
        metode: Pembayaran.values.byName(row['metode'] as String),
        tanggal: DateTime.fromMillisecondsSinceEpoch(row['tanggal'] as int),
        catatan: row['catatan'] as String,
      );
}

/// Formatter nominal pengeluaran dengan format ribuan Indonesia.
///
/// Mengubah input seperti 50000 menjadi 50.000 secara otomatis.
/// Pemformatan hanya memengaruhi tampilan, bukan nilai numerik
/// yang disimpan ke database SQLite.
class NominalInputFormatter extends TextInputFormatter {
  /// Menghapus karakter selain angka dan menambahkan pemisah ribuan.
  static String format(String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');

    return digits.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => '.',
    );
  }

  /// Memformat nominal setiap kali pengguna mengubah input.
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    // Membatasi nominal maksimal 12 digit.
    if (digits.length > 12) {
      return oldValue;
    }

    final formatted = format(digits);

    // Menghitung jumlah digit sebelum posisi kursor.
    final cursor =
        newValue.selection.end.clamp(0, newValue.text.length).toInt();

    final digitsBeforeCursor = newValue.text
        .substring(0, cursor)
        .replaceAll(RegExp(r'[^0-9]'), '')
        .length;

    // Menyesuaikan posisi kursor setelah pemisah ribuan ditambahkan.
    int offset = 0;
    int count = 0;

    while (offset < formatted.length && count < digitsBeforeCursor) {
      if (formatted[offset] != '.') {
        count++;
      }
      offset++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}
