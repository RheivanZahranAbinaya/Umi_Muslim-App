import '../data/doa_data.dart';
import '../model/doa_model.dart';

class DoaRepository {
  Future<List<DoaModel>> getListDoa() async {
    // Mengambil langsung dari localDoaList tanpa http.get
    try {
      final List<DoaModel> results = localDoaList.map((e) => DoaModel.fromJson(e)).toList();
      return results;
    } catch (e) {
      throw Exception("Gagal memproses data lokal: $e");
    }
  }
}