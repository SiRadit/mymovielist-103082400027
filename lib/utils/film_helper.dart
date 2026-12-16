// Helper SQLite: semua akses database film ada di sini.
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/film.dart';

class FilmHelper {
  static const _tabel = 'film';
  static Database? _db; // satu koneksi dipakai bersama

  /// Membuka database (dan membuatnya jika belum ada).
  Future<Database> db() async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'mymovielist.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (d, versi) => createTable(d),
    );
    return _db!;
  }

  /// Membuat tabel film saat database pertama kali dibuat.
  Future<void> createTable(Database d) => d.execute('''
    CREATE TABLE $_tabel(
      id TEXT PRIMARY KEY,
      judul TEXT NOT NULL,
      genre TEXT NOT NULL,
      rating REAL NOT NULL,
      tgl_tonton TEXT NOT NULL,
      catatan TEXT,
      poster_path TEXT,
      alamat TEXT,
      lat REAL,
      lng REAL
    )''');

  /// Create: menambah satu film.
  Future<void> addItem(Film f) async {
    final d = await db();
    await d.insert(
      _tabel,
      f.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Read: mengambil semua film, terbaru di atas.
  Future<List<Film>> readItem() async {
    final d = await db();
    final baris = await d.query(_tabel, orderBy: 'tgl_tonton DESC');
    return baris.map(Film.fromMap).toList();
  }

  /// Update: hanya baris dengan id yang sama.
  Future<void> updateItem(Film f) async {
    final d = await db();
    await d.update(_tabel, f.toMap(), where: 'id = ?', whereArgs: [f.id]);
  }

  /// Delete: hanya baris dengan id yang sama.
  Future<void> deleteItem(String id) async {
    final d = await db();
    await d.delete(_tabel, where: 'id = ?', whereArgs: [id]);
  }
}
