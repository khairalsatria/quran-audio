// Model data Surah yang digunakan pada aplikasi Quran Audio Player.

class Surah {
  final int number;
  final String name;
  final String englishName;
  final int numberOfAyahs;
  final String artistName; // Representasi "Artist" sesuai instruksi soal

  Surah({
    required this.number,
    required this.name,
    required this.englishName,
    required this.numberOfAyahs,
    this.artistName = "Mishary Rashid Alafasy", // Default Qari
  });

  /// Membuat objek Surah dari response JSON Quran Cloud API.
  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      numberOfAyahs: json['numberOfAyahs'],
    );
  }
}