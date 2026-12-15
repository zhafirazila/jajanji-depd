import 'package:flutter/foundation.dart';
import '../models/pengingat.dart';
import '../repositories/pengingat_repository.dart';
import '../services/pengingat_service.dart';

class PengingatViewModel extends ChangeNotifier {
  PengingatViewModel(this._repo, this._service);
  final PengingatRepository _repo;
  final PengingatService _service;
  Pengingat data = const Pengingat();
  bool sibuk = true;
  bool gagalMuat = false;
  String? pesan;
  bool _disposed = false;

  void _kabar() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> muat() async {
    sibuk = true;
    gagalMuat = false;
    pesan = null;
    _kabar();
    try {
      data = await _repo.baca();
    } catch (e) {
      gagalMuat = true;
      pesan = 'Pengaturan pengingat gagal dimuat.';
      debugPrint('$e');
    } finally {
      sibuk = false;
      _kabar();
    }
  }

  Future<void> ubah(Pengingat baru) async {
    if (sibuk || gagalMuat) return;
    sibuk = true;
    pesan = null;
    _kabar();
    final lama = data;
    var jadwalDiubah = false;
    try {
      if (baru.aktif) {
        await _service.jadwalkan(baru);
        jadwalDiubah = true;
      } else if (lama.aktif) {
        await _service.batalkan();
        jadwalDiubah = true;
      }
      await _repo.simpan(baru);
      data = baru;
    } catch (e) {
      if (jadwalDiubah) {
        try {
          if (lama.aktif) {
            await _service.jadwalkan(lama);
          } else {
            await _service.batalkan();
          }
        } catch (rollback) {
          debugPrint('$rollback');
        }
      }
      pesan = e is IzinPengingatException
          ? e.pesan
          : 'Pengingat gagal diperbarui. Coba lagi.';
      debugPrint('$e');
    } finally {
      sibuk = false;
      _kabar();
    }
  }
}
