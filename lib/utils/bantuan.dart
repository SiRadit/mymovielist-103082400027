// Fungsi bantu yang dipakai banyak halaman.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Get.back() hanya menutup snackbar jika snackbar sedang tampil,
/// jadi snackbar ditutup dulu agar halaman/dialog benar-benar tertutup.
Future<void> kembali() async {
  if (Get.isSnackbarOpen) await Get.closeCurrentSnackbar();
  Get.back();
}

void notif(String judul, String pesan, Color warna) {
  Get.snackbar(
    judul,
    pesan,
    backgroundColor: warna,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
    duration: const Duration(seconds: 2),
  );
}

String formatTanggal(DateTime t) => '${t.day}/${t.month}/${t.year}';
