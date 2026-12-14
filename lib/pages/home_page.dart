// Kerangka utama dengan Bottom Navigation 3 tab.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'beranda_page.dart';
import 'film_list_page.dart';
import 'profil_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tab = 0.obs;
    return Obx(
      () => Scaffold(
        // IndexedStack menyimpan state semua tab, hanya satu yang tampil.
        body: IndexedStack(
          index: tab.value,
          children: const [BerandaPage(), FilmListPage(), ProfilPage()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: tab.value,
          onTap: (i) => tab.value = i,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Film'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
