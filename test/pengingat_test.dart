import 'package:flutter_test/flutter_test.dart';
import 'package:jajanji/models/pengingat.dart';
import 'package:jajanji/repositories/pengingat_repository.dart';
import 'package:jajanji/services/pengingat_service.dart';
import 'package:jajanji/viewmodels/pengingat_viewmodel.dart';

class _Repo implements PengingatRepository {
  Pengingat data = const Pengingat();
  @override Future<Pengingat> baca() async => data;
  @override Future<void> simpan(Pengingat nilai) async { data = nilai; }
}
class _Service implements PengingatService {
  Pengingat? jadwal;
  bool ditolak = false;
  @override Future<void> jadwalkan(Pengingat data) async {
    if (ditolak) throw const IzinPengingatException('Izin ditolak');
    jadwal = data;
  }
  @override Future<void> batalkan() async { jadwal = null; }
}
void main() {
  late _Repo repo;
  late _Service service;
  late PengingatViewModel vm;
  setUp(() async { repo = _Repo(); service = _Service(); vm = PengingatViewModel(repo, service); await vm.muat(); });
  tearDown(() => vm.dispose());
  test('default nonaktif dan format jam', () { expect(vm.data.aktif, false); expect(const Pengingat(jam: 8, menit: 5).label, '08:05'); });
  test('jam nonaktif tersimpan tanpa jadwal', () async { await vm.ubah(vm.data.copyWith(jam: 9, menit: 15)); expect(repo.data.label, '09:15'); expect(service.jadwal, isNull); });
  test('aktifkan dan ubah jadwal', () async { await vm.ubah(vm.data.copyWith(aktif: true)); expect(service.jadwal?.aktif, true); await vm.ubah(vm.data.copyWith(jam: 7, menit: 30)); expect(service.jadwal?.label, '07:30'); expect(repo.data.label, '07:30'); });
  test('nonaktif membatalkan jadwal', () async { await vm.ubah(vm.data.copyWith(aktif: true)); await vm.ubah(vm.data.copyWith(aktif: false)); expect(service.jadwal, isNull); expect(repo.data.aktif, false); });
  test('izin ditolak tidak menyimpan status aktif', () async { service.ditolak = true; await vm.ubah(vm.data.copyWith(aktif: true)); expect(vm.data.aktif, false); expect(repo.data.aktif, false); expect(vm.pesan, 'Izin ditolak'); });
  test('muat kembali preferensi yang tersimpan', () async { await vm.ubah(vm.data.copyWith(aktif: true, jam: 6)); final baru = PengingatViewModel(repo, service); await baru.muat(); expect(baru.data.aktif, true); expect(baru.data.label, '06:00'); baru.dispose(); });
}
