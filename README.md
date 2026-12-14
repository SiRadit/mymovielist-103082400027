# MyMovieList
Nama: [isi] | NIM: [isi] | Kelas: [isi]

Aplikasi katalog film pribadi.

## Fitur
Statistik beranda, tambah/edit/hapus film, filter genre, profil, foto poster.

## Tech Stack
Flutter, Dart, GetX, camera

## Cara Run
1. `flutter create --project-name mymovielist --platforms android .`
2. Hapus `test/widget_test.dart`
3. Di `android/app/src/main/AndroidManifest.xml`, di atas `<application>`:
   `<uses-permission android:name="android.permission.CAMERA" />`
4. Di `android/app/build.gradle.kts`: `minSdk = 21`
5. `flutter pub get`, lalu `flutter run`

Catatan: data tersimpan di memori (hilang saat app ditutup).

## Screenshot
Simpan 5 gambar di `docs/screenshots/` lalu tautkan di sini.

## Credit
[tulis dokumentasi, tutorial, dan bantuan AI yang dipakai]
