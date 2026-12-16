// Model data satu film (juga bisa diubah ke/dari Map untuk SQLite).
const daftarGenre = ['Action', 'Drama', 'Comedy', 'Horror', 'Sci-Fi'];

class Film {
  String id;
  String judul;
  String genre;
  double rating; // 0.0 - 10.0
  DateTime tglTonton;
  String catatan;
  String? posterPath; // tanda ? berarti boleh null (belum ada foto)
  String? alamat; // lokasi nonton (dipakai di Soal 4)
  double? lat;
  double? lng;

  Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
    this.alamat,
    this.lat,
    this.lng,
  });

  /// Objek -> Map, supaya bisa disimpan sebagai satu baris tabel.
  Map<String, Object?> toMap() => {
    'id': id,
    'judul': judul,
    'genre': genre,
    'rating': rating,
    'tgl_tonton': tglTonton.toIso8601String(),
    'catatan': catatan,
    'poster_path': posterPath,
    'alamat': alamat,
    'lat': lat,
    'lng': lng,
  };

  /// Map (satu baris tabel) -> objek Film.
  factory Film.fromMap(Map<String, Object?> m) => Film(
    id: m['id'] as String,
    judul: m['judul'] as String,
    genre: m['genre'] as String,
    rating: (m['rating'] as num).toDouble(),
    tglTonton: DateTime.parse(m['tgl_tonton'] as String),
    catatan: (m['catatan'] as String?) ?? '',
    posterPath: m['poster_path'] as String?,
    alamat: m['alamat'] as String?,
    lat: (m['lat'] as num?)?.toDouble(),
    lng: (m['lng'] as num?)?.toDouble(),
  );
}
