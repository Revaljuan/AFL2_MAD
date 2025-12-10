// Import Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Import NoteRepository untuk operasi database
import 'repository/note_repository.dart';
// Import NoteViewModel untuk state catatan
import 'viewmodels/note_viewmodel.dart';
// Import NoteModel untuk tipe data catatan
import 'models/note_model.dart';

// Provider untuk menyimpan kata kunci search
final searchTextProvider = StateProvider<String>((ref) => "");

// Provider untuk repository
final noteRepositoryProvider = Provider((ref) => NoteRepository());

// Provider untuk ViewModel (StateNotifierProvider) dengan state AsyncValue List<NoteModel>
final noteViewModelProvider =
    StateNotifierProvider<NoteViewModel, AsyncValue<List<NoteModel>>>((ref) {
  // Buat instance NoteViewModel dengan menginject repository dan ref
  return NoteViewModel(ref.read(noteRepositoryProvider), ref);
});
