// Beranda: header gradient, statistik, dan 3 film terbaru.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/statistik.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  Widget metrik(String label, String nilai) => Expanded(
    child: Column(
      children: [
        Text(
          nilai,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, textAlign: TextAlign.center),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();
    return Obx(() {
      final film = c.daftarFilm.toList();
      // Urutkan dari tanggal tonton terbaru, ambil maksimal 3.
      final terbaru =
          (film.toList()..sort((a, b) => b.tglTonton.compareTo(a.tglTonton)))
              .take(3)
              .toList();
      return ListView(
        padding: EdgeInsets.zero,
        children: [
          // Stack menumpuk widget: Card menimpa bagian bawah header.
          Stack(
            children: [
              Container(
                height: 180,
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 0),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo, Colors.purple],
                  ),
                ),
                child: const Text(
                  'MyMovieList',
                  style: TextStyle(color: Colors.white, fontSize: 28),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 130, 16, 0),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        metrik('Total Film', '${film.length}'),
                        metrik('Rata Rating', '${hitungRataRating(film)}'),
                        metrik('Genre Top', genreTerbanyak(film)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Film Terbaru', style: TextStyle(fontSize: 18)),
          ),
          SizedBox(
            height: 180,
            child: terbaru.isEmpty
                ? const Center(child: Text('Belum ada film'))
                : ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final f in terbaru)
                        GestureDetector(
                          onTap: () => Get.to(() => FilmDetailPage(id: f.id)),
                          child: Container(
                            width: 130,
                            margin: const EdgeInsets.only(left: 16),
                            child: Column(
                              children: [
                                Expanded(
                                  child: SizedBox.expand(
                                    child: PosterFilm(path: f.posterPath),
                                  ),
                                ),
                                Text(
                                  f.judul,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      );
    });
  }
}
