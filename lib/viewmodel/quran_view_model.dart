import 'package:flutter/foundation.dart';
import '../model/quran_model.dart';
import '../repository/quran_repository.dart';

class QuranViewModel extends ChangeNotifier {
  final QuranRepository _repo = QuranRepository();

  List<QuranSurah> _surahList = [];
  List<QuranAyat> _detailAyat = [];
  bool _isLoading = false;

  List<QuranSurah> get surahList => _surahList;
  List<QuranAyat> get detailAyat => _detailAyat;
  bool get isLoading => _isLoading;

  Future<void> fetchListSurah() async {
    _isLoading = true;
    notifyListeners();
    try {
      _surahList = await _repo.getListSurah();
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchDetailSurah(int nomor) async {
    _isLoading = true;
    _detailAyat = []; // Clear previous data
    notifyListeners();
    try {
      _detailAyat = await _repo.getDetailSurah(nomor);
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}