import 'package:flutter/material.dart';
import 'pendaftaran_awal.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B6623),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'MAHASISWA BARU',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF0B6623), width: 2),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/mahasiswa.png', width: 130),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Selamat Datang Mahasiswa Baru!\n' 
                      'Saatnya wujudkan mimpi dan ciptakan masa depan gemilang bersama kami.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _buildMenuButton(context, 'Fasilitas Kampus'),
            const SizedBox(height: 20),
            _buildMenuButton(context, 'Fakultas & Program Studi'),
            const SizedBox(height: 20),
            _buildMenuButton(context, 'Pendaftaran Awal Mahasiswa Baru'),
            const SizedBox(height: 20),
            _buildMenuButton(context, 'Pendaftaran Ulang Mahasiswa Baru'),
            const SizedBox(height: 20),
            _buildMenuButton(context, 'Cek Status Pendaftaran'),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF065F38),
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: () {
        if (title == 'Pendaftaran Awal Mahasiswa Baru') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PendaftaranAwalPage(),
            ),
          );
        } else {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('$title diklik')));
        }
      },
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}

