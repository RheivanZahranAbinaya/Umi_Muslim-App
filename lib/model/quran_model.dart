class QuranSurah {
  final int nomor;
  final String namaLatin;
  final String arti;
  final int jumlahAyat;

  QuranSurah({
    required this.nomor,
    required this.namaLatin,
    required this.arti,
    required this.jumlahAyat,
  });

  factory QuranSurah.fromJson(Map<String, dynamic> json) {
    return QuranSurah(
      nomor: json['nomor'],
      namaLatin: json['namaLatin'],
      arti: json['arti'],
      jumlahAyat: json['jumlahAyat'],
    );
  }
}

class QuranAyat {
  final int nomorAyat;
  final String teksArab;
  final String teksLatin;
  final String teksIndonesia;

  QuranAyat({
    required this.nomorAyat,
    required this.teksArab,
    required this.teksLatin,
    required this.teksIndonesia,
  });

  factory QuranAyat.fromJson(Map<String, dynamic> json) {
    return QuranAyat(
      nomorAyat: json['nomorAyat'],
      teksArab: json['teksArab'],
      teksLatin: json['teksLatin'],
      teksIndonesia: json['teksIndonesia'],
    );
  }
}