import 'package:flutter/services.dart';

/// Menampilkan rupiah bulat dengan pemisah ribuan Indonesia (titik).
///
/// Contoh: `50000` menjadi `50.000`. Formatter tidak mengubah tipe data
/// penyimpanan: ViewModel tetap mengonversi nominal menjadi integer.
class NominalInputFormatter extends TextInputFormatter {
  static const int maxDigits = 12;

  /// Mengambil digit tanpa simbol mata uang maupun pemisah ribuan.
  static String digitsOnly(String value) =>
      value.replaceAll(RegExp(r'[^0-9]'), '');

  /// Digunakan juga untuk menampilkan nominal awal pada formulir edit.
  static String format(String value) => digitsOnly(value).replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => '.',
      );

  /// Memformat perubahan input dan mempertahankan posisi kursor.
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Jangan mengganggu komposisi teks yang masih dikelola keyboard.
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }
    var digits = digitsOnly(newValue.text);
    if (digits.length > maxDigits) return oldValue;

    int digitCount(int offset) => digitsOnly(newValue.text.substring(
          0,
          offset.clamp(0, newValue.text.length).toInt(),
        )).length;

    var base = digitCount(newValue.selection.baseOffset);
    var extent = digitCount(newValue.selection.extentOffset);
    final oldCursor = oldValue.selection.end;

    // Backspace tepat setelah titik harus tetap dapat menghapus angka,
    // bukan sekadar menghasilkan titik yang langsung ditambahkan kembali.
    if (oldValue.selection.isCollapsed &&
        newValue.selection.isCollapsed &&
        oldCursor > 0 &&
        oldCursor <= oldValue.text.length &&
        newValue.selection.end == oldCursor - 1 &&
        oldValue.text[oldCursor - 1] == '.' &&
        oldValue.text.length == newValue.text.length + 1 &&
        digits == digitsOnly(oldValue.text) &&
        base > 0) {
      digits = digits.replaceRange(base - 1, base, '');
      base--;
      extent = base;
    }

    final formatted = format(digits);
    int cursorFor(int count) {
      var offset = 0;
      var seen = 0;
      while (offset < formatted.length && seen < count) {
        if (formatted[offset] != '.') seen++;
        offset++;
      }
      return offset;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection(
        baseOffset: cursorFor(base),
        extentOffset: cursorFor(extent),
      ),
    );
  }
}
