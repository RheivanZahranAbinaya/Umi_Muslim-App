import 'package:flutter/material.dart';
import '../model/doa_model.dart';
import '../repository/doa_repository.dart';

class DoaViewModel extends ChangeNotifier {
  final DoaRepository _repo = DoaRepository();

  List<DoaModel> _doaList = [];
  bool _isLoading = false;

  List<DoaModel> get doaList => _doaList;
  bool get isLoading => _isLoading;

  Future<void> fetchListDoa() async {
    // Jika sudah ada data, tidak perlu load lagi (biar kencang)
    if (_doaList.isNotEmpty) return;

    _isLoading = true;
    notifyListeners();

    try {
      _doaList = await _repo.getListDoa();
    } catch (e) {
      debugPrint("Terjadi kesalahan: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}