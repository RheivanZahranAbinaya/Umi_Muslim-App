class DoaModel {
  final String id;
  final String judul;
  final String arab;
  final String latin;
  final String arti;

  DoaModel({
    required this.id,
    required this.judul,
    required this.arab,
    required this.latin,
    required this.arti,
  });

  factory DoaModel.fromJson(Map<String, dynamic> json) {
    return DoaModel(
      id: json['id'].toString(),
      judul: json['doa'] ?? '',
      arab: json['ayat'] ?? '',
      latin: json['latin'] ?? '',
      arti: json['artinya'] ?? '',
    );
  }
}