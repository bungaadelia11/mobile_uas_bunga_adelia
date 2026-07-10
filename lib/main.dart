import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UAS Mobile - Bunga Adelia', // [cite: 11]
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Set tema warna biru netral standar tugas kuliah
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0), // Biru Utama
          secondary: const Color(0xFF64B5F6), // Soft Blue
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}