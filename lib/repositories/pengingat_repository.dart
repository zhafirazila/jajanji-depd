import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import '../data/app_database.dart';
import '../models/pengingat.dart';

abstract interface class PengingatRepository {
  Future<Pengingat> baca();
  Future<void> simpan(Pengingat data);
}

class SqlitePengingatRepository implements PengingatRepository {
  SqlitePengingatRepository(this._database);
  final AppDatabase _database;
  static const _kunci = 'pengingat_harian';

  @override
  Future<Pengingat> baca() async {
    final db = await _database.database;
    final rows = await db.query('preferensi',
        where: 'kunci = ?', whereArgs: [_kunci], limit: 1);
    if (rows.isEmpty) return const Pengingat();
    final data =
        jsonDecode(rows.first['nilai'] as String) as Map<String, dynamic>;
    return Pengingat(
        aktif: data['aktif'] as bool,
        jam: data['jam'] as int,
        menit: data['menit'] as int);
  }

  @override
  Future<void> simpan(Pengingat data) async {
    final db = await _database.database;
    await db.insert(
        'preferensi',
        {
          'kunci': _kunci,
          'nilai': jsonEncode(
              {'aktif': data.aktif, 'jam': data.jam, 'menit': data.menit}),
        },
        conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
