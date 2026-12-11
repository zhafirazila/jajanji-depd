import 'package:flutter/foundation.dart';
import '../models/pengeluaran.dart';

/// Mengelola state formulir tambah dan edit pengeluaran (lapisan ViewModel).
/// Validasi dan konversi nominal dilakukan di sini, bukan di widget View.
class FormPengeluaranViewModel extends ChangeNotifier {
  FormPengeluaranViewModel(Pengeluaran? awal)
      : id = awal?.id,
        _nominal = awal?.nominal.toString() ?? '',
        kategori = awal?.kategori,
        metode = awal?.metode,
        tanggal = awal?.tanggal ?? DateTime.now(),
        catatan = awal?.catatan ?? '';

  /// ID null untuk transaksi baru; ID terisi untuk perubahan transaksi.
  final int? id;
  String _nominal;
  Kategori? kategori;
  Pembayaran? metode;
  DateTime tanggal;
  String catatan;

  // Pesan terpisah agar setiap kesalahan tampil pada kolom terkait.
  String? errorNominal;
  String? errorKategori;
  String? errorMetode;
  String? errorTanggal;

  /// Nilai input dapat mengandung titik pemisah ribuan.
  String get nominal => _nominal;
  set nominal(String value) {
    _nominal = value;
    // Setelah pengguna memperbaiki input, hilangkan pesan lama.
    if (errorNominal != null) {
      errorNominal = null;
      notifyListeners();
    }
  }

  /// Kompatibilitas dengan pembaca pesan validasi lama.
  String? get error =>
      errorNominal ?? errorKategori ?? errorMetode ?? errorTanggal;

  /// Menyimpan satu kategori dan menghapus pesan kesalahannya.
  void pilihKategori(Kategori v) {
    kategori = v;
    errorKategori = null;
    notifyListeners();
  }

  /// Menyimpan pilihan metode pembayaran tunai atau digital.
  void pilihMetode(Pembayaran v) {
    metode = v;
    errorMetode = null;
    notifyListeners();
  }

  /// Tanggal otomatis dapat diganti sesuai waktu transaksi pengguna.
  void pilihTanggal(DateTime v) {
    tanggal = v;
    errorTanggal = null;
    notifyListeners();
  }

  /// Memeriksa seluruh isian wajib dan menghasilkan model [Pengeluaran].
  /// Mengembalikan null ketika ada kesalahan; tidak melakukan operasi SQLite.
  Pengeluaran? validasi() {
    final bersih = nominal.replaceAll('.', '').trim();
    final angka = int.tryParse(bersih);
    errorNominal = null;
    if (bersih.isEmpty) {
      errorNominal = 'Masukkan nominal pengeluaran.';
    } else if (angka == null) {
      errorNominal = 'Nominal pengeluaran tidak valid.';
    } else if (angka <= 0) {
      errorNominal = 'Masukkan nominal lebih dari Rp0.';
    } else if (angka > 999999999999) {
      errorNominal = 'Nominal melebihi batas maksimum.';
    }

    // Semua kolom wajib diperiksa dalam satu tindakan Simpan.
    errorKategori =
        kategori == null ? 'Pilih satu kategori sebelum menyimpan.' : null;
    errorMetode = metode == null ? 'Pilih metode pembayaran.' : null;

    // Bandingkan tanggal kalender lokal, bukan jam transaksi.
    // Hari ini tetap sah; tanggal setelah hari ini tidak boleh disimpan.
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final lokal = tanggal.toLocal();
    final hariTransaksi = DateTime(lokal.year, lokal.month, lokal.day);
    errorTanggal = hariTransaksi.isAfter(hariIni)
        ? 'Tanggal pengeluaran tidak boleh melebihi hari ini.'
        : null;
    notifyListeners();
    if (error != null || angka == null) return null;

    return Pengeluaran(
      id: id,
      nominal: angka,
      kategori: kategori!,
      metode: metode!,
      tanggal: tanggal,
      catatan: catatan.trim(),
    );
  }
}
