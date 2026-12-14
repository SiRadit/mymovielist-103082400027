// Model data satu film.
const daftarGenre = ['Action', 'Drama', 'Comedy', 'Horror', 'Sci-Fi'];

class Film {
  String id;
  String judul;
  String genre;
  double rating; // 0.0 - 10.0
  DateTime tglTonton;
  String catatan;
  String? posterPath; // tanda ? berarti boleh null (belum ada foto)

  Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
  });
}
