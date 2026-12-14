// Widget reusable: chip filter genre dan warna tiap genre.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';

const warnaGenre = {
  'Action': Colors.red,
  'Drama': Colors.blue,
  'Comedy': Colors.orange,
  'Horror': Colors.purple,
  'Sci-Fi': Colors.teal,
};

class ChipFilter extends StatelessWidget {
  const ChipFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(8),
      child: Obx(
        () => Row(
          children: [
            for (final g in ['', ...daftarGenre])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(g.isEmpty ? 'Semua' : g),
                  selected: c.filterGenre.value == g,
                  selectedColor: Colors.amber,
                  onSelected: (_) => c.gantiFilter(g),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
