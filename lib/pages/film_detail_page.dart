// Detail satu film; FAB membuka kamera untuk foto poster.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/bantuan.dart';
import '../widgets/chip_filter.dart';
import '../widgets/kartu_film.dart';
import 'kamera_page.dart';

class FilmDetailPage extends StatelessWidget {
  const FilmDetailPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Film')),
      // Obx membuat poster langsung muncul setelah foto disimpan.
      body: Obx(() {
        final f = c.cariFilm(id);
        if (f == null) return const Center(child: Text('Film tidak ada'));
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(height: 280, child: PosterFilm(path: f.posterPath)),
            Text(f.judul, style: const TextStyle(fontSize: 30)),
            Align(
              alignment: Alignment.centerLeft,
              child: Chip(
                label: Text(f.genre),
                backgroundColor: warnaGenre[f.genre],
                labelStyle: const TextStyle(color: Colors.white),
              ),
            ),
            // Rating 0-10 diubah menjadi 5 bintang.
            Row(
              children: [
                for (var i = 0; i < 5; i++)
                  Icon(
                    f.rating / 2 >= i + 1
                        ? Icons.star
                        : f.rating / 2 > i
                        ? Icons.star_half
                        : Icons.star_border,
                    color: Colors.amber,
                  ),
                Text(' ${f.rating}'),
              ],
            ),
            Text('Ditonton: ${formatTanggal(f.tglTonton)}'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(f.catatan.isEmpty ? 'Tanpa catatan' : f.catatan),
              ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => KameraFilmPage(id: id)),
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
