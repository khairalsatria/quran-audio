import 'package:get/get.dart';
import '../../../data/models/surah_model.dart';
import '../../../data/providers/quran_api.dart';

/// Controller untuk mengelola data surah dan fitur pencarian.
class HomeController extends GetxController {
  final QuranApi _api = QuranApi();

  var allSurah = <Surah>[].obs;
  var filteredSurah = <Surah>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchSurah();
    super.onInit();
  }

  /// Mengambil daftar surah dari Quran Cloud API.
  void fetchSurah() async {
    try {
      isLoading(true);
      final response = await _api.getSurahList();
      if (response.statusCode == 200) {
        var list = response.body['data'] as List;
        allSurah.value = list.map((e) => Surah.fromJson(e)).toList();
        filteredSurah.value = allSurah; // Set default list
      }
    } finally {
      isLoading(false);
    }
  }

  /// Memfilter surah berdasarkan nama surah atau nama qari.
  void searchSurahOrArtist(String query) {
    if (query.isEmpty) {
      filteredSurah.value = allSurah;
    } else {
      filteredSurah.value = allSurah.where((surah) {
        return surah.englishName.toLowerCase().contains(query.toLowerCase()) ||
            surah.artistName.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  }
}