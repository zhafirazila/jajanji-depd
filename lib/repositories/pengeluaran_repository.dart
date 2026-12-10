import '../models/pengeluaran.dart';

abstract interface class PengeluaranRepository {
  Future<List<Pengeluaran>> semua();
  Future<void> tambah(Pengeluaran data);
  Future<void> ubah(Pengeluaran data);
  Future<void> hapus(int id);
}
