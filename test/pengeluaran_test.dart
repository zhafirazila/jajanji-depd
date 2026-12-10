import 'package:flutter_test/flutter_test.dart';
import 'package:jajanji/core/format.dart';
import 'package:jajanji/models/pengeluaran.dart';
import 'package:jajanji/repositories/pengeluaran_repository.dart';
import 'package:jajanji/viewmodels/form_pengeluaran_viewmodel.dart';
import 'package:jajanji/viewmodels/pengeluaran_viewmodel.dart';

class FakeRepository implements PengeluaranRepository {
  final _rows = <Pengeluaran>[];
  int _nextId = 1;
  @override
  Future<List<Pengeluaran>> semua() async => List.of(_rows);
  @override
  Future<void> tambah(Pengeluaran p) async {
    _rows.add(Pengeluaran.fromMap({...p.toMap(), 'id': _nextId++}));
  }

  @override
  Future<void> ubah(Pengeluaran p) async {
    final i = _rows.indexWhere((x) => x.id == p.id);
    if (i < 0) throw StateError('Tidak ditemukan');
    _rows[i] = p;
  }

  @override
  Future<void> hapus(int id) async {
    _rows.removeWhere((p) => p.id == id);
  }
}

void main() {
  final tanggal = DateTime(2026, 12, 8);
  Pengeluaran data(int n, {int? id, DateTime? d}) => Pengeluaran(
      id: id,
      nominal: n,
      kategori: Kategori.makanan,
      metode: Pembayaran.tunai,
      tanggal: d ?? tanggal);
  test('Model round trip mempertahankan data', () {
    final x = Pengeluaran.fromMap(data(18000, id: 1).toMap());
    expect(x.id, 1);
    expect(x.nominal, 18000);
    expect(x.tanggal, tanggal);
    expect(x.kategori, Kategori.makanan);
    expect(x.metode, Pembayaran.tunai);
  });
  test('Validasi menolak nominal nol dan pilihan kosong', () {
    final form = FormPengeluaranViewModel(null);
    addTearDown(form.dispose);
    form.nominal = '0';
    expect(form.validasi(), isNull);
    form.nominal = '18000';
    expect(form.validasi(), isNull);
    form.pilihKategori(Kategori.makanan);
    expect(form.validasi(), isNull);
    form.pilihMetode(Pembayaran.tunai);
    expect(form.validasi()?.nominal, 18000);
  });
  test('CRUD dan rekap memakai data yang sama', () async {
    final vm = PengeluaranViewModel(FakeRepository());
    addTearDown(vm.dispose);
    await vm.muat();
    expect(vm.data, isEmpty);
    expect(await vm.simpan(data(18000)), isTrue);
    expect(await vm.simpan(data(5000, d: DateTime(2026, 11, 30))), isTrue);
    expect(vm.total(vm.periode(tanggal)), 18000);
    expect(vm.perKategori(vm.periode(tanggal))[Kategori.makanan], 18000);
    final id = vm.periode(tanggal).single.id!;
    expect(await vm.simpan(data(22000, id: id)), isTrue);
    expect(vm.total(vm.periode(tanggal)), 22000);
    expect(await vm.hapus(id), isTrue);
    expect(vm.periode(tanggal), isEmpty);
    expect(vm.data.length, 1);
  });
  test('Format rupiah', () {
    expect(rupiah(185000), 'Rp185.000');
    expect(rupiah(-18000), '-Rp18.000');
  });
}
