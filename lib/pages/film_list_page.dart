// Daftar film: filter genre, tambah, detail, edit, dan hapus.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/bantuan.dart';
import '../widgets/chip_filter.dart';
import '../widgets/film_form.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  void dialogTambah() {
    final c = Get.find<FilmController>();
    Get.dialog(
      AlertDialog(
        title: const Text('Tambah Film'),
        content: SizedBox(
          width: 320,
          child: SingleChildScrollView(
            child: FilmForm(
              labelSimpan: 'SIMPAN',
              onSimpan: (film) async {
                await c.tambahFilm(film);
                await kembali(); // tutup dialog dulu, baru notifikasi
                notif('Berhasil', '${film.judul} ditambahkan', Colors.green);
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Tombol Edit: form yang sama dengan tambah, tampil di bottom sheet.
  void sheetEdit(Film film) {
    final c = Get.find<FilmController>();
    Get.bottomSheet(
      // Builder agar padding mengikuti tinggi keyboard.
      Builder(
        builder: (ctx) => Material(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              MediaQuery.of(ctx).viewInsets.bottom + 16,
            ),
            child: SingleChildScrollView(
              child: FilmForm(
                film: film, // form terisi data lama
                labelSimpan: 'PERBARUI',
                onSimpan: (baru) async {
                  await c.updateFilm(baru);
                  await kembali();
                  notif('Diperbarui', '${baru.judul} diperbarui', Colors.blue);
                },
              ),
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void dialogHapus(Film film) {
    Get.dialog(
      AlertDialog(
        title: Text('Hapus film ${film.judul}?'),
        actions: [
          const TextButton(onPressed: kembali, child: Text('BATAL')),
          TextButton(
            onPressed: () async {
              await Get.find<FilmController>().hapusFilm(film.id);
              await kembali();
              notif('Dihapus', '${film.judul} dihapus', Colors.orange);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),
      body: Column(
        children: [
          const ChipFilter(),
          Expanded(
            child: Obx(() {
              final film = c.filmTersaring;
              if (film.isEmpty) {
                return const Center(child: Text('Belum ada film'));
              }
              return ListView.builder(
                itemCount: film.length,
                itemBuilder: (_, i) => KartuFilm(
                  film: film[i],
                  onTap: () => Get.to(() => FilmDetailPage(id: film[i].id)),
                  onLongPress: () => Get.to(() => FilmEditPage(film: film[i])),
                  onDoubleTap: () => dialogHapus(film[i]),
                  onEdit: () => sheetEdit(film[i]),
                  onDelete: () => dialogHapus(film[i]),
                ),
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Mau tambah film?'),
            action: SnackBarAction(label: 'TAMBAH', onPressed: dialogTambah),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
