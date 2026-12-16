// Form film yang dipakai dialog Tambah dan halaman Edit (prinsip DRY).
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../utils/bantuan.dart';

class FilmForm extends StatefulWidget {
  const FilmForm({
    super.key,
    this.film,
    required this.labelSimpan,
    required this.onSimpan,
  });
  final Film? film; // null = tambah, ada isi = edit
  final String labelSimpan;
  final Future<void> Function(Film) onSimpan;

  @override
  State<FilmForm> createState() => _FilmFormState();
}

class _FilmFormState extends State<FilmForm> {
  final kunci = GlobalKey<FormState>(); // untuk menjalankan validasi
  late final judul = TextEditingController(text: widget.film?.judul);
  late final catatan = TextEditingController(text: widget.film?.catatan);
  late final genre = (widget.film?.genre ?? daftarGenre.first).obs;
  late final rating = (widget.film?.rating ?? 5.0).obs;
  late final tanggal = (widget.film?.tglTonton ?? DateTime.now()).obs;

  @override
  void dispose() {
    // Wajib dibuang agar tidak terjadi kebocoran memori.
    judul.dispose();
    catatan.dispose();
    super.dispose();
  }

  Future<void> pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: tanggal.value,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (hasil != null) tanggal.value = hasil;
  }

  Future<void> simpan() async {
    if (!kunci.currentState!.validate()) {
      notif('Gagal', 'Periksa kembali judul film', Colors.red);
      return;
    }
    await widget.onSimpan(
      Film(
        // Saat edit, id dan poster lama dipertahankan.
        id: widget.film?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        judul: judul.text.trim(),
        genre: genre.value,
        rating: rating.value,
        tglTonton: tanggal.value,
        catatan: catatan.text.trim(),
        posterPath: widget.film?.posterPath,
        alamat: widget.film?.alamat,
        lat: widget.film?.lat,
        lng: widget.film?.lng,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: kunci,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: judul,
            decoration: const InputDecoration(labelText: 'Judul'),
            validator: (v) => (v ?? '').trim().length < 2
                ? 'Judul wajib diisi minimal 2 karakter'
                : null,
          ),
          TextField(
            controller: catatan,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Catatan'),
          ),
          DropdownButtonFormField<String>(
            initialValue: genre.value,
            decoration: const InputDecoration(labelText: 'Genre'),
            items: [
              for (final g in daftarGenre)
                DropdownMenuItem(value: g, child: Text(g)),
            ],
            onChanged: (v) => genre.value = v!,
          ),
          Obx(
            () => Column(
              children: [
                Text('Rating: ${rating.value}'),
                Slider(
                  value: rating.value,
                  max: 10,
                  divisions: 20, // 10 / 20 = step 0.5
                  label: '${rating.value}',
                  onChanged: (v) => rating.value = v,
                ),
                TextButton.icon(
                  onPressed: pilihTanggal,
                  icon: const Icon(Icons.calendar_today),
                  label: Text(formatTanggal(tanggal.value)),
                ),
              ],
            ),
          ),
          OverflowBar(
            spacing: 8,
            children: [
              const TextButton(onPressed: kembali, child: Text('BATAL')),
              FilledButton(onPressed: simpan, child: Text(widget.labelSimpan)),
            ],
          ),
        ],
      ),
    );
  }
}
