# Katalog FreeToGame

Aplikasi mobile berbasis Flutter dan Dart untuk menampilkan daftar game PC gratis secara *real-time* dari REST API publik [FreeToGame](https://www.freetogame.com/api-doc). Proyek ini merupakan pengembangan lanjutan dari Tugas UTS menuju Tugas UAS Praktikum Pemrograman Mobile.

**Identitas Mahasiswa**
- **Nama:** Muhammad Raffi Fahlevi
- **NIM:** 240605110017
- **Kelas:** G
- **Program Studi:** Teknik Informatika, UIN Maulana Malik Ibrahim Malang

## Fitur Utama (UTS)
- **Daftar Game Terintegrasi API:** Menampilkan katalog game PC gratis dari endpoint `https://www.freetogame.com/api/games?platform=pc`.
- **Antarmuka Berbasis Kartu (Card UI):** Menyajikan *thumbnail*, judul, genre, dan platform game menggunakan komponen Material Design 3.
- **Penanganan Kondisi Asinkron:** Menangani status *Loading*, *Success*, data kosong, dan *Error* menggunakan `FutureBuilder`.

## Fitur & Halaman Baru (UAS)
- **Pencarian *Real-Time* (*Search Bar*):** Memfilter daftar game berdasarkan judul atau genre secara langsung di halaman utama, dilengkapi tombol hapus teks (`X`).
- **Halaman Detail Game (`GameDetailPage`):** Halaman baru yang dapat diakses dengan mengetuk kartu game (`Navigator.push`) untuk mengambil data dari endpoint `https://www.freetogame.com/api/game?id={id}`. Menampilkan:
  - *Thumbnail* utama, judul, dan *chip* status/genre/platform
  - Deskripsi lengkap game
  - Informasi game (*developer*, *publisher*, tanggal rilis, platform)
  - Spesifikasi sistem minimum (*OS, Processor, Memory, Graphics, Storage*)
  - Galeri *screenshot* horizontal
- **Penanganan Error & Tombol Coba Lagi:** Menampilkan pesan kesalahan dan tombol **Coba Lagi** pada halaman detail apabila koneksi jaringan gagal.

## Teknologi & Package
- **Flutter & Dart**
- **`http`**: Package eksternal untuk melakukan permintaan HTTP GET secara asinkron ke REST API FreeToGame.
- **FreeToGame REST API**: Sumber data katalog dan detail game gratis.

## Struktur Direktori `lib/`
```text
lib/
├── game_model.dart        # Model data Game, GameDetail, SystemRequirements, GameScreenshot
├── game_detail_page.dart  # Halaman detail game (UAS)
└── main.dart              # Halaman utama, search bar, dan navigasi (UTS & UAS)
```

## Cara Menjalankan Aplikasi
1. Clone repositori ini:
   ```bash
   git clone [https://github.com/Hoult-09/uas-katalog-freetogame.git](https://github.com/Hoult-09/uas-katalog-freetogame.git)
   ```
2. Masuk ke direktori proyek:
   ```bash
   cd uas-katalog-freetogame
   ```
3. Unduh semua dependensi:
   ```bash
   flutter pub get
   ```
4. Pastikan perangkat atau emulator terhubung dan memiliki akses internet, lalu jalankan aplikasi:
   ```bash
   flutter run
   ```
