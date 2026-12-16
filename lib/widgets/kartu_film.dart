// Widget reusable: poster dan kartu film.
import 'dart:io';

import 'package:flutter/material.dart';

import '../models/film.dart';

class PosterFilm extends StatelessWidget {
  const PosterFilm({super.key, this.path});
  final String? path;

  @override
  Widget build(BuildContext context) {
    // Tampilkan placeholder jika belum ada foto.
    if (path == null) {
      return const ColoredBox(
        color: Colors.black12,
        child: Center(child: Icon(Icons.movie, size: 40)),
      );
    }
    return Image.file(
      File(path!),
      fit: BoxFit.cover,
      // File foto bisa hilang (cache dibersihkan sistem): tampilkan ikon.
      errorBuilder: (_, _, _) => const Icon(Icons.broken_image),
    );
  }
}

class KartuFilm extends StatelessWidget {
  const KartuFilm({
    super.key,
    required this.film,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
    this.onEdit,
    this.onDelete,
  });
  final Film film;
  final VoidCallback? onTap, onLongPress, onDoubleTap, onEdit, onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: ListTile(
          leading: SizedBox(
            width: 48,
            child: PosterFilm(path: film.posterPath),
          ),
          title: Text(film.judul, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text('${film.genre} • ⭐ ${film.rating}'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(onPressed: onEdit, icon: const Icon(Icons.edit)),
              IconButton(onPressed: onDelete, icon: const Icon(Icons.delete)),
            ],
          ),
        ),
      ),
    );
  }
}
