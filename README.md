# Quran Audio

Quran Audio adalah aplikasi mobile berbasis Flutter yang memanfaatkan Quran Cloud API untuk menampilkan daftar surah dan memutar audio tilawah Al-Quran dengan pengalaman penggunaan seperti aplikasi music player.

## Features

### Search

* Search surah berdasarkan nama surah.
* Search berdasarkan nama qari (artist).

### Audio Playback

* Play audio surah.
* Pause audio.
* Resume audio.
* Previous surah.
* Next surah.
* Auto play next surah saat audio selesai.

### Progress Tracking

* Menampilkan posisi audio saat ini.
* Menampilkan total durasi audio.
* Progress bar yang diperbarui secara real-time.
* Seeking menggunakan slider.

### User Interface

* Daftar surah dengan fitur pencarian.
* Halaman audio player.
* Mini player pada halaman utama.
* Custom application icon.

---

## State Management

Aplikasi menggunakan **GetX** untuk pengelolaan state.

GetX digunakan untuk:

* Mengelola daftar surah.
* Mengelola fitur pencarian.
* Mengelola status audio playback.
* Mengelola posisi audio dan durasi.
* Mengelola mini player dan playlist.

---

## Project Structure

```text
lib
├── app
│   ├── data
│   │   ├── models
│   │   └── providers
│   ├── modules
│   │   ├── home
│   │   └── player
│   └── routes
└── main.dart
```

---

## Packages

| Package                | Purpose                       |
| ---------------------- | ----------------------------- |
| get                    | State Management & Navigation |
| just_audio             | Audio Playback                |
| flutter_launcher_icons | Custom App Icon               |

---

## API

Data surah diperoleh dari:

https://api.alquran.cloud/v1/surah

Audio surah menggunakan:

https://cdn.islamic.network

---

## Testing

Aplikasi telah mengimplementasikan:

### Unit Test

* Search functionality test pada HomeController.

### Widget Test

* Widget rendering test untuk memastikan tampilan UI berhasil dirender.

Menjalankan test:
flutter test

---

## Installation

Clone repository:
git clone (https://github.com/khairalsatria/quran-audio.git)


Masuk ke folder project:
cd quran_player_app


Install dependency:
flutter pub get

Menjalankan aplikasi:
flutter run

---

## Screenshots

Tambahkan screenshot berikut:

* Home Screen
* Search Feature
* Player Screen
* Mini Player

---

## Future Improvements

* Playlist queue.
* Repeat mode.
* Shuffle mode.
* Additional widget and unit tests.
* Download audio for offline playback.

---

## Author

Khairal Satria
