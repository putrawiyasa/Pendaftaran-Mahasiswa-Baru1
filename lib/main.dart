import 'package:flutter/material.dart';
import 'login.dart';
import 'home.dart';
import 'pendaftaran_awal.dart';

void main() {
  runApp(const KilemUniversityApp());
}

class KilemUniversityApp extends StatelessWidget {
  const KilemUniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kilem University',
      theme: ThemeData(
        primaryColor: const Color(0xFF0B6623),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B6623)),
        useMaterial3: true,
      ),
      home: const LoginPage(), // 👈 Halaman pertama yang tampil
      routes: {
        '/home': (context) => const HomePage(),
        '/pendaftaran-awal': (context) => const PendaftaranAwalPage(),
      },
    );
  }
}
