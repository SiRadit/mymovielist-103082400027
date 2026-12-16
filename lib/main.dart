// Titik awal aplikasi: mendaftarkan controller dan menjalankan app.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/film_controller.dart';
import 'pages/home_page.dart';

void main() {
  // Wajib sebelum memakai plugin (sqflite) di luar widget.
  WidgetsFlutterBinding.ensureInitialized();
  // Get.put = dependency injection: satu controller untuk semua halaman.
  Get.put(FilmController());
  // GetMaterialApp wajib agar Get.to, Get.snackbar, Get.dialog bisa dipakai.
  runApp(
    GetMaterialApp(
      title: 'MyMovieList',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const HomePage(),
    ),
  );
}
