import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Menggunakan Scaffold untuk struktur halaman yang konsisten.
    return Scaffold(
      // 2. Menambahkan AppBar dengan judul dan tombol kembali otomatis.
      // Tombol kembali akan muncul secara otomatis karena halaman ini dibuka menggunakan Navigator.push().
      appBar: AppBar(
        title: const Text('Profile Page'),
      ),
      // 3. Isi halaman (body) sekarang berada di dalam Scaffold.
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Widget untuk menampilkan foto profil dalam bentuk lingkaran.
              const CircleAvatar(
                radius: 80,
                backgroundImage: NetworkImage('https://i.imgur.com/5O8oWC1.jpeg'),
                backgroundColor: Colors.grey,
              ),
              const SizedBox(height: 24),
              _buildProfileInfo('Nama', 'Agustinus Wahyu Wibowo'),
              const Divider(), // Garis pemisah
              _buildProfileInfo('NIM', '124230028'),
              const Divider(),
              _buildProfileInfo('Tempat, Tanggal Lahir', 'Sleman, 04 Agustus 2004'),
              const Divider(),
              _buildProfileInfo('Hobi', 'Bola Voli'),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi bantuan untuk membuat baris informasi profil (tidak ada perubahan).
  Widget _buildProfileInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}