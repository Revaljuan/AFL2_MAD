// Import Flutter UI
import 'package:flutter/material.dart';
// Import Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Import HomePage sebagai halaman utama
import 'views/home_page.dart';

// Fungsi utama aplikasi
void main() {
  // Jalankan aplikasi dengan ProviderScope agar Riverpod bisa digunakan
  runApp(const ProviderScope(child: MyApp()));
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  // Konstruktor
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hilangkan banner debug
      debugShowCheckedModeBanner: false,
      // Halaman utama
      home: const HomePage(),
    );
  }
}
