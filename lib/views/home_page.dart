// Import Flutter UI
import 'package:flutter/material.dart';
// Import Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Import provider untuk akses state global
import '../../providers.dart';
// Import AppColors untuk warna aplikasi
import '../utils/colors.dart';
// Import DetailPage untuk navigasi halaman detail
import 'detail_page.dart';

// HomePage sebagai ConsumerWidget untuk akses provider
class HomePage extends ConsumerWidget {
  // Konstruktor
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Ambil list notes dari ViewModel
    final notes = ref.watch(noteViewModelProvider);
    // Ambil kata kunci search
    final searchText = ref.watch(searchTextProvider);

    // Scaffold utama halaman
    return Scaffold(
      // Warna background halaman
      backgroundColor: AppColors.white,
      // AppBar
      appBar: AppBar(
        // Warna AppBar
        backgroundColor: AppColors.primary,
        // Judul AppBar
        title: const Text(
          "Daily Notes",
          // Warna teks judul
          style: TextStyle(color: AppColors.darkblue),
        ),
        // Elevasi
        elevation: 0,
      ),
      // Tombol tambah note
      floatingActionButton: FloatingActionButton(
        // Warna tombol
        backgroundColor: AppColors.secondary,
        // Aksi tombol
        onPressed: () {
          // Navigasi ke DetailPage kosong untuk tambah note
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DetailPage()),
          );
        },
        // Ikon tombol
        child: const Icon(Icons.add, color: AppColors.white),
      ),
      // Body halaman
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              // Aksi saat mengetik
              onChanged: (v) {
                // Update state searchTextProvider
                ref.read(searchTextProvider.notifier).state = v;
                // Reload notes sesuai keyword
                ref.read(noteViewModelProvider.notifier).loadNotes();
              },
              // Dekorasi TextField
              decoration: InputDecoration(
                hintText: "Cari catatan...", // Placeholder
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.primary), // Ikon search
                filled: true, // Background diisi warna
                fillColor:
                    AppColors.secondary.withOpacity(0.3), // Warna background
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12), // Sudut border
                  borderSide: const BorderSide(
                      color: AppColors.primary), // Warna border
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
          ),

          // List Notes
          Expanded(
            child: notes.when(
              // Jika data berhasil dimuat
              data: (list) {
                // Jika list kosong
                if (list.isEmpty) {
                  return const Center(child: Text("Belum ada catatan"));
                }
                // ListView untuk menampilkan semua note
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final item = list[i];
                    // Card untuk setiap note
                    return Card(
                      color: AppColors.white, // Warna card
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12), // Sudut card
                        side: const BorderSide(
                            color: AppColors.primary), // Border card
                      ),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        // Judul note
                        title: Text(
                          item.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkblue, // Warna teks judul
                          ),
                        ),
                        // Aksi tap note
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailPage(note: item), // Buka detail note
                          ),
                        ),
                        // Tombol edit dan delete
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Tombol edit
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DetailPage(note: item), // Edit note
                                  ),
                                );
                              },
                            ),
                            // Tombol delete
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                // Hapus note
                                ref
                                    .read(noteViewModelProvider.notifier)
                                    .deleteNote(item.id!);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              // State loading
              loading: () => const Center(child: CircularProgressIndicator()),
              // State error
              error: (e, _) => Center(child: Text("Error: $e")),
            ),
          ),
        ],
      ),
    );
  }
}
