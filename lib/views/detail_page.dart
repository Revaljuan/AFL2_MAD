// Import Flutter UI
import 'package:flutter/material.dart';
// Import Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Import provider untuk akses ViewModel
import '../../providers.dart';
// Import NoteModel untuk tipe data catatan
import '../../models/note_model.dart';
// Import AppColors untuk warna aplikasi
import '../utils/colors.dart';

// Halaman DetailPage untuk tambah/edit catatan
class DetailPage extends ConsumerStatefulWidget {
  // Catatan yang akan diedit (nullable untuk tambah baru)
  final NoteModel? note;
  // Konstruktor
  const DetailPage({super.key, this.note});

  @override
  ConsumerState<DetailPage> createState() => _DetailPageState();
}

// State untuk DetailPage
class _DetailPageState extends ConsumerState<DetailPage> {
  // Controller untuk judul
  late TextEditingController titleC;
  // Controller untuk isi catatan
  late TextEditingController contentC;

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data note jika ada
    titleC = TextEditingController(text: widget.note?.title ?? "");
    contentC = TextEditingController(text: widget.note?.content ?? "");
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold utama halaman
    return Scaffold(
      // Warna background halaman
      backgroundColor: AppColors.white,
      // AppBar
      appBar: AppBar(
        // Warna AppBar
        backgroundColor: AppColors.primary,
        // Judul AppBar sesuai mode tambah/edit
        title: Text(
          widget.note == null ? "Tambah Catatan" : "Edit Catatan",
          style: const TextStyle(color: AppColors.darkblue),
        ),
        elevation: 0, // tanpa shadow
      ),
      // Tombol simpan
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary, // warna tombol
        child: const Icon(Icons.save, color: AppColors.white), // ikon save
        onPressed: () async {
          // Jika tambah catatan baru
          if (widget.note == null) {
            ref
                .read(noteViewModelProvider.notifier)
                .addNote(titleC.text, contentC.text); // panggil addNote
          } else {
            // Jika edit catatan
            ref.read(noteViewModelProvider.notifier).updateNote(
                  NoteModel(
                    id: widget.note!.id,
                    title: titleC.text,
                    content: contentC.text,
                  ),
                );
          }
          Navigator.pop(context); // kembali ke HomePage
        },
      ),
      // Body halaman
      body: Padding(
        padding: const EdgeInsets.all(16), // padding halaman
        child: Column(
          children: [
            // TextField untuk judul
            TextField(
              controller: titleC,
              decoration: const InputDecoration(
                labelText: "Judul",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16), // jarak
            // TextField untuk isi catatan
            Expanded(
              child: TextField(
                controller: contentC,
                expands: true, // memperluas TextField
                maxLines: null, // tidak ada batas baris
                decoration: const InputDecoration(
                  labelText: "Isi Catatan",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
