import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/modules/home/views/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( // Wajib menggunakan GetMaterialApp agar navigasi GetX berfungsi
      title: 'Quran Music Player',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark, // Membuat tema gelap minimalis & modern
        ),
      ),
      home: HomeScreen(),
    );
  }
}