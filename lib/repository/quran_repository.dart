import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/quran_model.dart';

class QuranRepository {
  Future<List<QuranSurah>> getListSurah() async {
    final url = Uri.parse('https://equran.id/api/v2/surat');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final jsonMap = json.decode(res.body);
      final List data = jsonMap['data'];
      return data.map((e) => QuranSurah.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat surat');
    }
  }

  Future<List<QuranAyat>> getDetailSurah(int nomorSurat) async {
    final url = Uri.parse('https://equran.id/api/v2/surat/$nomorSurat');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final jsonMap = json.decode(res.body);
      final List ayatList = jsonMap['data']['ayat'];
      return ayatList.map((e) => QuranAyat.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat detail surat');
    }
  }
}