import '../data/app_database.dart';
import '../models/pengeluaran.dart';
import 'pengeluaran_repository.dart';

class SqlitePengeluaranRepository implements PengeluaranRepository {
  SqlitePengeluaranRepository(this._database);
  final AppDatabase _database;
  @override
  Future<List<Pengeluaran>> semua() async {
    final db = await _database.database;
    final rows =
        await db.query('pengeluaran', orderBy: 'tanggal DESC, id DESC');
    return rows.map(Pengeluaran.fromMap).toList(growable: false);
  }

  @override
  Future<void> tambah(Pengeluaran data) async {
    if (data.id != null || data.nominal <= 0) {
      throw ArgumentError('Transaksi baru tidak valid');
    }
    await (await _database.database).insert('pengeluaran', data.toMap());
  }

  @override
  Future<void> ubah(Pengeluaran data) async {
    if (data.id == null || data.nominal <= 0) {
      throw ArgumentError('Transaksi tidak valid');
    }
    final map = data.toMap()..remove('id');
    final count = await (await _database.database)
        .update('pengeluaran', map, where: 'id = ?', whereArgs: [data.id]);
    if (count != 1) throw StateError('Transaksi tidak ditemukan');
  }

  @override
  Future<void> hapus(int id) async {
    final count = await (await _database.database)
        .delete('pengeluaran', where: 'id = ?', whereArgs: [id]);
    if (count != 1) throw StateError('Transaksi tidak ditemukan');
  }
}
