import 'package:flutter_test/flutter_test.dart';
import 'package:quran_player_app/app/data/models/surah_model.dart';
import 'package:quran_player_app/app/modules/home/controllers/home_controller.dart';

void main() {
  test('Fungsi filter pencarian harus menyaring data berdasarkan nama', () {
    final controller = HomeController();

    // Mengisi data tiruan (mock data) ke dalam allSurah
    controller.allSurah.value = [
      Surah(number: 1, name: "الفاتحة", englishName: "Al-Fatiha", numberOfAyahs: 7),
      Surah(number: 2, name: "البقرة", englishName: "Al-Baqarah", numberOfAyahs: 286),
    ];

    // Menjalankan fungsi pencarian dengan kata kunci "Baqarah"
    controller.searchSurahOrArtist("Baqarah");

    // Memastikan hasil pencarian hanya mengembalikan 1 surah dan namanya sesuai
    expect(controller.filteredSurah.length, 1);
    expect(controller.filteredSurah.first.englishName, "Al-Baqarah");
  });
}