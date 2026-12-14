// Unit test untuk fungsi statistik.
import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/models/film.dart';
import 'package:mymovielist/utils/statistik.dart';

Film film(String genre, double rating) => Film(
  id: '$genre$rating',
  judul: 'Uji',
  genre: genre,
  rating: rating,
  tglTonton: DateTime(2026),
  catatan: '',
);

void main() {
  final data = [film('Drama', 7), film('Action', 9), film('Drama', 8.5)];

  test('rata-rata list kosong = 0.0', () {
    expect(hitungRataRating([]), 0.0);
  });
  test('rata-rata dibulatkan 2 desimal', () {
    expect(hitungRataRating(data), 8.17);
  });
  test('genre list kosong', () {
    expect(genreTerbanyak([]), 'Belum ada');
  });
  test('genre terbanyak', () {
    expect(genreTerbanyak(data), 'Drama');
  });
  test('favorit disaring dan urut menurun', () {
    expect(filterFavorit(data, 8).map((f) => f.rating), [9, 8.5]);
  });
}
