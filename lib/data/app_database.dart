import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Satu koneksi database digunakan oleh seluruh repository.
class AppDatabase {
  Future<Database>? _opening;
  Future<Database> get database => _opening ??= _open();

  Future<Database> _open() async {
    try {
      return await openDatabase(p.join(await getDatabasesPath(), 'jajanji.db'),
          version: 1, onCreate: (db, version) async {
        await db.execute('''CREATE TABLE pengeluaran (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nominal INTEGER NOT NULL CHECK(nominal > 0),
            kategori TEXT NOT NULL, metode TEXT NOT NULL,
            tanggal INTEGER NOT NULL, catatan TEXT NOT NULL DEFAULT ''
          )''');
        await db.execute(
            'CREATE INDEX idx_pengeluaran_tanggal ON pengeluaran(tanggal)');
        await db.execute(
            'CREATE TABLE preferensi (kunci TEXT PRIMARY KEY, nilai TEXT NOT NULL)');
      });
    } catch (_) {
      _opening = null;
      rethrow;
    }
  }
}
