import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/player_controller.dart';

/// Halaman pemutar audio untuk surah yang sedang dipilih.
class PlayerScreen extends StatelessWidget {
  // Mencari instance PlayerController yang sudah di-inject di HomeScreen
  final PlayerController controller = Get.find<PlayerController>();

  PlayerScreen({super.key});

  /// Mengubah durasi menjadi format mm:ss atau hh:mm:ss.
  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }

    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Now Playing"),
        centerTitle: true,
      ),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(Icons.music_note_rounded, size: 100, color: Colors.teal),
              ),
              const SizedBox(height: 32),

              Obx(() => Text(
                controller.currentSurah.value?.englishName ?? "Loading...",
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              )),
              const SizedBox(height: 8),

              Obx(() => Text(
                controller.currentSurah.value?.artistName ?? "Unknown Artist",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              )),
              const SizedBox(height: 40),

              Obx(() {
                double maxDuration = controller.duration.value.inSeconds.toDouble();
                double currentPosition = controller.position.value.inSeconds.toDouble();

                // Mencegah nilai slider melebihi durasi audio saat buffering.
                if (currentPosition > maxDuration) {
                  currentPosition = maxDuration;
                }

                return Slider(
                  min: 0,
                  // Menghindari error ketika durasi audio belum tersedia.
                  max: maxDuration <= 0 ? 1.0 : maxDuration,
                  value: currentPosition,
                  activeColor: Colors.teal,
                  inactiveColor: Colors.grey[700],
                  onChanged: (value) {
                    controller.seek(value.toInt());
                  },
                );
              }),

              // 5. Penunjuk Waktu (Current Position & Total Duration) - Reactive
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => Text(_formatDuration(controller.position.value))),
                    Obx(() => Text(_formatDuration(controller.duration.value))),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Kontrol navigasi audio: previous, play/pause, dan next.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  IconButton(
                    iconSize: 48,
                    color: Colors.teal,
                    icon: const Icon(
                      Icons.skip_previous_rounded,
                    ),
                    onPressed: controller.previousSurah,
                  ),

                  Obx(
                        () => IconButton(
                      iconSize: 72,
                      color: Colors.teal,
                      icon: Icon(
                        controller.isPlaying.value
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_filled_rounded,
                      ),
                      onPressed: controller.togglePlayPause,
                    ),
                  ),

                  IconButton(
                    iconSize: 48,
                    color: Colors.teal,
                    icon: const Icon(
                      Icons.skip_next_rounded,
                    ),
                    onPressed: controller.nextSurah,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}