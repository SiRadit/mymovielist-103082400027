// Pusat state: semua perubahan data film lewat sini.
import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  // .obs membuat variabel "diamati": Obx otomatis rebuild saat berubah.
  var daftarFilm = <Film>[].obs;
  var filterGenre = ''.obs; // '' = semua genre

  List<Film> get filmTersaring => daftarFilm
      .where((f) => filterGenre.value.isEmpty || f.genre == filterGenre.value)
      .toList();

  Film? cariFilm(String id) => daftarFilm.firstWhereOrNull((f) => f.id == id);

  void tambahFilm(Film film) => daftarFilm.add(film);

  void updateFilm(Film film) {
    final i = daftarFilm.indexWhere((f) => f.id == film.id);
    if (i != -1) daftarFilm[i] = film;
  }

  void hapusFilm(String id) => daftarFilm.removeWhere((f) => f.id == id);

  void setPosterPath(String id, String path) {
    cariFilm(id)?.posterPath = path;
    // Mengubah isi objek tidak terdeteksi, jadi list di-refresh manual.
    daftarFilm.refresh();
  }

  void gantiFilter(String genre) => filterGenre.value = genre;
}
