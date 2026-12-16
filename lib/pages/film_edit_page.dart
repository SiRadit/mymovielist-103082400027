// Halaman edit: form terisi data film yang dipilih.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/bantuan.dart';
import '../widgets/film_form.dart';

class FilmEditPage extends StatelessWidget {
  const FilmEditPage({super.key, required this.film});
  final Film film;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Film')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FilmForm(
          film: film,
          labelSimpan: 'PERBARUI',
          onSimpan: (baru) async {
            await Get.find<FilmController>().updateFilm(baru);
            await kembali();
            notif('Diperbarui', '${baru.judul} diperbarui', Colors.blue);
          },
        ),
      ),
    );
  }
}
