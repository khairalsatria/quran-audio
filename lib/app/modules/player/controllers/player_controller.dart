import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import '../../../data/models/surah_model.dart';

/// Controller untuk mengelola audio playback dan playlist surah.
class PlayerController extends GetxController {
  final AudioPlayer _audioPlayer = AudioPlayer();

  var isPlaying = false.obs;
  var duration = Duration.zero.obs;
  var position = Duration.zero.obs;

  var currentSurah = Rxn<Surah>();

  final playlist = <Surah>[].obs;
  var currentIndex = 0.obs;

  /// Menghubungkan stream audio dengan state aplikasi.
  @override
  void onInit() {
    super.onInit();

    _audioPlayer.playerStateStream.listen((state) {
      isPlaying.value = state.playing;

      if (state.processingState == ProcessingState.completed) {
        nextSurah();
      }
    });

    _audioPlayer.durationStream.listen((d) {
      if (d != null) {
        duration.value = d;
      }
    });

    _audioPlayer.positionStream.listen((p) {
      position.value = p;
    });
  }

  /// Menyiapkan playlist dan memulai surah yang dipilih pengguna.
  void setPlaylist(List<Surah> surahs, int index) {
    playlist.assignAll(surahs);
    currentIndex.value = index;

    playSurah(playlist[index]);
  }

  /// Memutar audio surah yang dipilih.
  Future<void> playSurah(Surah surah) async {
    try {
      currentSurah.value = surah;

      String url =
          "https://cdn.islamic.network/quran/audio-surah/128/ar.alafasy/${surah.number}.mp3";

      await _audioPlayer.setUrl(url);

      await _audioPlayer.play();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal memutar audio",
      );
    }
  }

  /// Memutar surah sebelumnya dalam playlist.
  void previousSurah() {
    if (playlist.isEmpty) return;

    if (currentIndex.value > 0) {
      currentIndex.value--;

      playSurah(
        playlist[currentIndex.value],
      );
    }
  }

  /// Memutar surah berikutnya dalam playlist.
  void nextSurah() {
    if (playlist.isEmpty) return;

    if (currentIndex.value < playlist.length - 1) {
      currentIndex.value++;

      playSurah(
        playlist[currentIndex.value],
      );
    }
  }

  /// Mengubah status audio antara play dan pause.
  void togglePlayPause() {
    if (isPlaying.value) {
      _audioPlayer.pause();
    } else {
      _audioPlayer.play();
    }
  }

  /// Memindahkan posisi audio sesuai nilai slider.
  void seek(int seconds) {
    _audioPlayer.seek(
      Duration(seconds: seconds),
    );
  }

  /// Membersihkan resource audio ketika controller dihancurkan.
  @override
  void onClose() {
    _audioPlayer.dispose();
    super.onClose();
  }
}