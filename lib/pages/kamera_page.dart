// Kamera: preview, ganti kamera, ambil foto, dan pakai sebagai poster.
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/bantuan.dart';

class KameraFilmPage extends StatefulWidget {
  const KameraFilmPage({super.key, required this.id});
  final String id;

  @override
  State<KameraFilmPage> createState() => _KameraFilmPageState();
}

class _KameraFilmPageState extends State<KameraFilmPage>
    with WidgetsBindingObserver {
  final kamera = Rxn<CameraController>(); // Rxn = observable boleh null
  final foto = RxnString();
  var arah = CameraLensDirection.back; // default kamera belakang
  var sibuk = false; // cegah tombol ditekan berkali-kali

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    bukaKamera();
  }

  Future<void> bukaKamera() async {
    if (sibuk) return;
    sibuk = true;
    try {
      // Lepas kamera lama sebelum membuka yang baru (tanpa restart app).
      final lama = kamera.value;
      kamera.value = null;
      await lama?.dispose();
      final semua = await availableCameras();
      final pilihan = semua.firstWhere(
        (k) => k.lensDirection == arah,
        orElse: () => semua.first,
      );
      final baru = CameraController(
        pilihan,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await baru.initialize();
      if (mounted) {
        kamera.value = baru;
      } else {
        await baru.dispose();
      }
    } catch (e) {
      notif('Kamera gagal', '$e', Colors.red);
    } finally {
      sibuk = false;
    }
  }

  // Kamera dilepas saat app di background dan dibuka lagi saat kembali.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      final lama = kamera.value;
      kamera.value = null;
      lama?.dispose();
    } else if (state == AppLifecycleState.resumed && kamera.value == null) {
      bukaKamera();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    kamera.value?.dispose();
    super.dispose();
  }

  void gantiKamera() {
    if (sibuk) return;
    arah = arah == CameraLensDirection.back
        ? CameraLensDirection.front
        : CameraLensDirection.back;
    bukaKamera();
  }

  Future<void> ambilFoto() async {
    final k = kamera.value;
    if (k == null || k.value.isTakingPicture) return;
    final hasil = await k.takePicture();
    if (mounted) foto.value = hasil.path;
  }

  void lihatFoto() {
    Get.bottomSheet(
      Container(
        color: Colors.white,
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(child: Image.file(File(foto.value!))),
            OverflowBar(
              spacing: 8,
              children: [
                const TextButton(onPressed: kembali, child: Text('Close')),
                FilledButton(
                  onPressed: () async {
                    Get.find<FilmController>().setPosterPath(
                      widget.id,
                      foto.value!,
                    );
                    await kembali(); // tutup bottom sheet
                    await kembali(); // kembali ke Detail
                  },
                  child: const Text('Gunakan Foto Ini'),
                ),
              ],
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kamera Poster')),
      body: Stack(
        children: [
          Center(
            child: Obx(
              () => kamera.value == null
                  ? const CircularProgressIndicator()
                  : CameraPreview(kamera.value!),
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: Obx(
              () => foto.value == null
                  ? const SizedBox()
                  : GestureDetector(
                      onTap: lihatFoto,
                      child: Image.file(
                        File(foto.value!),
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: gantiKamera,
              icon: const Icon(Icons.cameraswitch, size: 32),
            ),
            IconButton(
              onPressed: ambilFoto,
              icon: const Icon(Icons.camera, size: 56),
            ),
          ],
        ),
      ),
    );
  }
}
