import 'package:sqflite/sqflite.dart';
import '../data/app_database.dart';

abstract interface class PreferensiRepository {
  Future<String?> bacaNama();
  Future<void> simpanNama(String nama);
}

class SqlitePreferensiRepository implements PreferensiRepository {
  SqlitePreferensiRepository(this._database);
  final AppDatabase _database;
  @override
  Future<String?> bacaNama() async {
    final rows = await (await _database.database)
        .query('preferensi', where: 'kunci = ?', whereArgs: ['nama'], limit: 1);
    return rows.isEmpty ? null : rows.first['nilai'] as String;
  }

  @override
  Future<void> simpanNama(String nama) async {
    await (await _database.database).insert(
        'preferensi', {'kunci': 'nama', 'nilai': nama},
        conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
