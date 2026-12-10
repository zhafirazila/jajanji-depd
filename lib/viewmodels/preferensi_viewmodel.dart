import 'package:flutter/foundation.dart';
import '../repositories/preferensi_repository.dart';

class PreferensiViewModel extends ChangeNotifier {
  PreferensiViewModel(this._repository);
  final PreferensiRepository _repository;
  String? nama;
  bool loading = true;
  bool menyimpan = false;
  String? error;
  Future<void> muat() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      nama = await _repository.bacaNama();
    } catch (e) {
      error = 'Preferensi gagal dimuat.';
      debugPrint('$e');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> simpanNama(String input) async {
    final value = input.trim();
    if (value.isEmpty || menyimpan) return false;
    menyimpan = true;
    notifyListeners();
    try {
      await _repository.simpanNama(value);
      nama = value;
      return true;
    } catch (e) {
      debugPrint('$e');
      return false;
    } finally {
      menyimpan = false;
      notifyListeners();
    }
  }
}
