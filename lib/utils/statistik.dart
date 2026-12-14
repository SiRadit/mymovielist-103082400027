// Fungsi murni untuk menghitung statistik film (mudah diuji).
import '../models/film.dart';

/// Rata-rata rating, dibulatkan 2 desimal.
double hitungRataRating(List<Film> film) {
  if (film.isEmpty) return 0.0; // cegah pembagian dengan nol
  // fold menjumlahkan semua rating mulai dari 0.
  final total = film.fold<double>(0, (jumlah, f) => jumlah + f.rating);
  return double.parse((total / film.length).toStringAsFixed(2));
}

/// Genre yang paling sering muncul. Jika seri, yang lebih dulu ditemukan.
String genreTerbanyak(List<Film> film) {
  if (film.isEmpty) return 'Belum ada';
  final hitung = <String, int>{}; // Map: genre -> jumlah
  for (final f in film) {
    hitung[f.genre] = (hitung[f.genre] ?? 0) + 1;
  }
  return hitung.entries.reduce((a, b) => b.value > a.value ? b : a).key;
}

/// Film dengan rating >= minRating, urut dari yang tertinggi.
List<Film> filterFavorit(List<Film> film, double minRating) {
  // where menyaring, ..sort mengurutkan list hasil saringan.
  return film.where((f) => f.rating >= minRating).toList()
    ..sort((a, b) => b.rating.compareTo(a.rating));
}
