// Import Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import repository catatan untuk akses database
import 'note_repository.dart';

// ===================================================
// PROVIDERS
// ===================================================

// Provider untuk repository catatan
// Menyediakan instance NoteRepository agar bisa digunakan di provider lain
final noteRepositoryProvider = Provider((ref) => NoteRepository());

// Provider untuk teks pencarian
// Digunakan untuk filter daftar catatan secara reaktif
final searchTextProvider = StateProvider<String>((ref) => '');

// Provider untuk daftar catatan
// Mengembalikan Future<List<Map>> yang otomatis terfilter oleh searchTextProvider
final notesProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // Ambil instance repository dari provider
  final repo = ref.read(noteRepositoryProvider);

  // Ambil nilai teks pencarian saat ini
  final search = ref.watch(searchTextProvider);

  // Jika search kosong, ambil semua catatan
  if (search.isEmpty) {
    return repo.getAllNotes();
  } else {
    // Jika ada keyword, ambil catatan yang sesuai keyword
    return repo.searchNotes(search);
  }
});
