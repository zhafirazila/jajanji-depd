import 'package:flutter/foundation.dart';
import '../models/pengeluaran.dart';
import '../repositories/pengeluaran_repository.dart';

/// State bersama untuk Beranda, Riwayat, Detail, dan Rekap.
class PengeluaranViewModel extends ChangeNotifier {
  PengeluaranViewModel(this._repository);
  final PengeluaranRepository _repository;
  List<Pengeluaran> _data = const [];
  bool loading = true;
  bool menyimpan = false;
  String? error;
  List<Pengeluaran> get data => List.unmodifiable(_data);
  Future<void> muat() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      _data = await _repository.semua();
    } catch (e) {
      error = 'Data gagal dimuat. Coba lagi.';
      debugPrint('$e');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // Setelah perubahan berhasil ditulis, baca kembali satu sumber data.
  Future<bool> _mutasi(Future<void> Function() action) async {
    if (menyimpan) return false;
    menyimpan = true;
    notifyListeners();
    try {
      await action();
      await muat();
      return true;
    } catch (e) {
      debugPrint('$e');
      return false;
    } finally {
      menyimpan = false;
      notifyListeners();
    }
  }

  Future<bool> simpan(Pengeluaran p) async {
    if (p.nominal <= 0) return false;
    final result = await _mutasi(
        () => p.id == null ? _repository.tambah(p) : _repository.ubah(p));
    notifyListeners();
    return result;
  }

  Future<bool> hapus(int id) async {
    final result = await _mutasi(() => _repository.hapus(id));
    notifyListeners();
    return result;
  }

  List<Pengeluaran> periode(DateTime bulan) => _data
      .where(
          (p) => p.tanggal.year == bulan.year && p.tanggal.month == bulan.month)
      .toList();
  int total(Iterable<Pengeluaran> items) =>
      items.fold(0, (sum, p) => sum + p.nominal);
  Map<Kategori, int> perKategori(Iterable<Pengeluaran> items) {
    final hasil = <Kategori, int>{};
    for (final p in items) {
      hasil.update(p.kategori, (v) => v + p.nominal, ifAbsent: () => p.nominal);
    }
    return hasil;
  }
}
