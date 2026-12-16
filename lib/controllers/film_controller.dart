// Pusat state: data disimpan di SQLite, tampilan mengikuti list .obs.
import 'package:get/get.dart';

import '../models/film.dart';
import '../utils/film_helper.dart';

class FilmController extends GetxController {
  final _helper = FilmHelper();
  var daftarFilm = <Film>[].obs;
  var filterGenre = ''.obs; // '' = semua genre

  List<Film> get filmTersaring => daftarFilm
      .where((f) => filterGenre.value.isEmpty || f.genre == filterGenre.value)
      .toList();

  @override
  void onInit() {
    super.onInit();
    muatData(); // dipanggil otomatis saat controller dibuat
  }

  /// Mengisi list dari database agar data kembali setelah app dibuka.
  Future<void> muatData() async =>
      daftarFilm.assignAll(await _helper.readItem());

  Film? cariFilm(String id) => daftarFilm.firstWhereOrNull((f) => f.id == id);

  // Urutan: simpan ke database dulu, baru ubah list agar layar ikut berubah.
  Future<void> tambahFilm(Film film) async {
    await _helper.addItem(film);
    daftarFilm.add(film);
  }

  Future<void> updateFilm(Film film) async {
    await _helper.updateItem(film);
    final i = daftarFilm.indexWhere((f) => f.id == film.id);
    if (i != -1) daftarFilm[i] = film;
  }

  Future<void> hapusFilm(String id) async {
    await _helper.deleteItem(id);
    daftarFilm.removeWhere((f) => f.id == id);
  }

  void setPosterPath(String id, String path) {
    final film = cariFilm(id);
    if (film == null) return;
    film.posterPath = path;
    _helper.updateItem(film);
    daftarFilm.refresh();
  }

  void gantiFilter(String genre) => filterGenre.value = genre;
}
