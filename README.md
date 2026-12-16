# MyMovieList
**Nama:** Raditya Prasna Putra Dharmawan | **NIM:** 103082400027 | **Kelas:** SE-07-02
**Mata kuliah:** Pemrograman Perangkat Bergerak (Semester Ganjil 2026/2027)

MyMovieList adalah aplikasi katalog film pribadi untuk mencatat film yang sudah atau mau ditonton.

## Fitur UTS
- Beranda: statistik (total film, rata-rata rating, genre teratas) dan 3 film terbaru
- Daftar film: filter genre, tambah, detail, edit, hapus
- Kamera: foto poster film dengan ganti kamera depan/belakang
- Profil: form biodata
- State management dan navigasi dengan GetX

### Screenshot UTS
| Beranda | Daftar Film | Detail |
|---|---|---|
| ![Beranda](docs/screenshots/1.png) | ![Daftar](docs/screenshots/2.png) | ![Detail](docs/screenshots/3.png) |

| Kamera | Profil |
|---|---|
| ![Kamera](docs/screenshots/4.png) | ![Profil](docs/screenshots/5.png) |

## Tech Stack
Flutter, Dart, GetX (`get`), `camera`, `sqflite`, `path`

## Cara Menjalankan
1. `flutter create --project-name mymovielist --platforms android .`
2. Hapus `test/widget_test.dart` (jika ada)
3. Tambahkan izin kamera di `android/app/src/main/AndroidManifest.xml`, di atas `<application>`:
   `<uses-permission android:name="android.permission.CAMERA" />`
4. `flutter pub get`
5. Jalankan di emulator Android: `flutter run`

## Fitur Tambahan UAS

### Soal 1 – SQLite
Data film disimpan di database lokal lewat class `FilmHelper` (`lib/utils/film_helper.dart`) dengan fungsi `db()`, `createTable()`, `addItem()`, `readItem()`, `updateItem()`, dan `deleteItem()`. Ubah dan hapus memakai `WHERE id = ?`. `FilmController` menyimpan ke database dulu, lalu memperbarui list `.obs` agar tampilan ikut berubah. Setiap card punya tombol Edit (ModalBottomSheet terisi data lama) dan Delete (dialog konfirmasi). Data tetap ada setelah aplikasi ditutup.

*(screenshot: daftar dengan tombol, bottom sheet edit, dialog hapus: tambahkan di sini)*

### Soal 2 – HTTP (mockapi.io)
*(menyusul)*

### Soal 3 – Firebase
*(menyusul)*

### Soal 4 – Maps & Place
*(menyusul)*

## Justifikasi Penyimpanan Data
*(diisi setelah Soal 1–3 selesai)*

## Kendala dan Solusi
- Build gagal `Could not close incremental caches`: menambahkan `kotlin.incremental=false` di `android/gradle.properties`.
- Build gagal pada plugin kamera (`CallbackToFutureAdapter not found`): memperbarui package `camera` ke 0.12.2.
- Aplikasi gagal jalan setelah restart laptop karena target perangkat kembali ke Windows: memilih emulator Android lagi.

## Credit
- Dokumentasi Flutter, Dart, dan package `get`, `camera`, `sqflite` (pub.dev)
- Bantuan AI (Claude, Anthropic) untuk pembuatan kode awal, penyelesaian error, dan penyusunan laporan, dengan izin dosen
- *(tulis tutorial YouTube yang kamu tonton, kalau ada)*
