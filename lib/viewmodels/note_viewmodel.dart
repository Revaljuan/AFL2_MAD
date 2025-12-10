// Import Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Import NoteModel untuk tipe data catatan
import '../models/note_model.dart';
// Import NoteRepository untuk operasi database
import '../repository/note_repository.dart';
// Import providers untuk akses provider lain (misal searchTextProvider)
import '../providers.dart';

// Deklarasi NoteViewModel sebagai StateNotifier dengan state AsyncValue List<NoteModel>
class NoteViewModel extends StateNotifier<AsyncValue<List<NoteModel>>> {
  // Repository untuk mengakses data
  final NoteRepository repo;
  // Ref untuk membaca provider lain
  final Ref ref;

  // Konstruktor menerima repo dan ref, langsung load notes saat dibuat
  NoteViewModel(this.repo, this.ref) : super(const AsyncValue.loading()) {
    loadNotes(); // load data awal
  }

  // Method untuk memuat catatan dari database, termasuk pencarian
  Future<void> loadNotes() async {
    final search = ref.read(searchTextProvider); // ambil kata kunci pencarian

    state = const AsyncValue.loading(); // set state menjadi loading

    try {
      // Jika search kosong ambil semua notes, kalau ada keyword lakukan search
      final result = search.isEmpty
          ? await repo.getAllNotes()
          : await repo.searchNotes(search);

      state = AsyncValue.data(result); // set state dengan data hasil query
    } catch (e, s) {
      state = AsyncValue.error(e, s); // set state error jika gagal
    }
  }

  // Method untuk menambah catatan baru
  Future<void> addNote(String title, String content) async {
    await repo.createNote(
        NoteModel(title: title, content: content)); // buat note baru
    await loadNotes(); // reload semua catatan
  }

  // Method untuk mengupdate catatan
  Future<void> updateNote(NoteModel note) async {
    await repo.updateNote(note); // update note di database
    await loadNotes(); // reload semua catatan
  }

  // Method untuk menghapus catatan
  Future<void> deleteNote(int id) async {
    await repo.deleteNote(id); // hapus note berdasarkan id
    await loadNotes(); // reload semua catatan
  }
}
