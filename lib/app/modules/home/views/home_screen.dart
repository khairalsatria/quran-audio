import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../../player/controllers/player_controller.dart';
import '../../player/views/player_screen.dart';

/// Halaman utama yang menampilkan daftar surah dan fitur pencarian.
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController homeController = Get.put(HomeController());
  final PlayerController playerController = Get.put(PlayerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quran Music Player"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  onChanged: homeController.searchSurahOrArtist,
                  decoration: InputDecoration(
                    hintText: "Search Surah or Qari...",
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.teal,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.teal,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: Obx(() {
                  // Menampilkan indikator loading saat data masih diambil dari API.
                  if (homeController.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Colors.teal,
                      ),
                    );
                  }

                  return ListView.builder(
                    // Menambahkan ruang agar daftar tidak tertutup mini player.
                  padding: EdgeInsets.only(
                      bottom: playerController.currentSurah.value != null
                          ? 80
                          : 16,
                    ),
                    itemCount: homeController.filteredSurah.length,
                    itemBuilder: (context, index) {
                      final surah =
                      homeController.filteredSurah[index];

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                          Colors.teal.withOpacity(0.2),
                          child: Text(
                            "${surah.number}",
                            style: const TextStyle(
                              color: Colors.teal,
                            ),
                          ),
                        ),
                        title: Text(
                          surah.englishName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(surah.artistName),
                        trailing: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.teal,
                        ),
                        onTap: () {
                          playerController.setPlaylist(
                            homeController.filteredSurah,
                            index,
                          );

                          Get.to(() => PlayerScreen());
                        },
                      );
                    },
                  );
                }),
              ),
            ],
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Obx(() {
              // Mini player akan muncul ketika ada audio yang sedang diputar.
              if (playerController.currentSurah.value == null) {
                return const SizedBox.shrink();
              }

              final current =
              playerController.currentSurah.value!;

              return GestureDetector(
                // Membuka halaman player dan memulai playlist dari surah yang dipilih.
                onTap: () {
                  Get.to(() => PlayerScreen());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color:
                        Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                    border: Border.all(
                      color:
                      Colors.teal.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.teal,
                        child: Icon(
                          Icons.music_note_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              current.englishName,
                              style: const TextStyle(
                                fontWeight:
                                FontWeight.bold,
                                fontSize: 14,
                              ),
                              maxLines: 1,
                              overflow:
                              TextOverflow.ellipsis,
                            ),
                            Text(
                              current.artistName,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                              maxLines: 1,
                              overflow:
                              TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        icon: Icon(
                          playerController.isPlaying.value
                              ? Icons.pause_circle_filled_rounded
                              : Icons.play_circle_filled_rounded,
                          color: Colors.teal,
                          size: 36,
                        ),
                        onPressed: () {
                          playerController.togglePlayPause();
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}