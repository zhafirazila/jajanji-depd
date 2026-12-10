import 'package:flutter/foundation.dart';
import '../models/pengeluaran.dart';

class FormPengeluaranViewModel extends ChangeNotifier {
  FormPengeluaranViewModel(Pengeluaran? awal)
      : id = awal?.id,
        nominal = awal?.nominal.toString() ?? '',
        kategori = awal?.kategori,
        metode = awal?.metode,
        tanggal = awal?.tanggal ?? DateTime.now(),
        catatan = awal?.catatan ?? '';
  final int? id;
  String nominal;
  Kategori? kategori;
  Pembayaran? metode;
  DateTime tanggal;
  String catatan;
  String? error;
  void pilihKategori(Kategori v) {
    kategori = v;
    notifyListeners();
  }

  void pilihMetode(Pembayaran v) {
    metode = v;
    notifyListeners();
  }

  void pilihTanggal(DateTime v) {
    tanggal = v;
    notifyListeners();
  }

  Pengeluaran? validasi() {
    final angka = int.tryParse(nominal.replaceAll('.', '').trim());
    if (angka == null || angka <= 0 || angka > 999999999999) {
      error = 'Masukkan nominal antara Rp1 dan Rp999.999.999.999.';
    } else if (kategori == null) {
      error = 'Pilih kategori pengeluaran.';
    } else if (metode == null) {
      error = 'Pilih metode pembayaran.';
    } else {
      error = null;
      notifyListeners();
      return Pengeluaran(
          id: id,
          nominal: angka,
          kategori: kategori!,
          metode: metode!,
          tanggal: tanggal,
          catatan: catatan.trim());
    }
    notifyListeners();
    return null;
  }
}
