import 'package:get/get.dart';

/// Service untuk mengambil data surah dari Quran Cloud API.
class QuranApi extends GetConnect {
  Future<Response> getSurahList() {
    return get('https://api.alquran.cloud/v1/surah');
  }
}