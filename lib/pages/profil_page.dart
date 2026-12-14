// Form biodata mahasiswa.
import 'package:flutter/material.dart';

import '../utils/bantuan.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  // Label dan ikon tiap field, agar tidak menulis TextField 4 kali.
  static const field = {
    'Nama Lengkap': Icons.person,
    'NIM': Icons.badge,
    'Kelas': Icons.class_,
    'Email': Icons.email,
  };
  final isian = List.generate(field.length, (_) => TextEditingController());

  @override
  void dispose() {
    for (final c in isian) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (i, e) in field.entries.indexed)
            TextField(
              controller: isian[i],
              decoration: InputDecoration(
                labelText: e.key,
                prefixIcon: Icon(e.value),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => notif('Tersimpan', 'Profil disimpan', Colors.teal),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
