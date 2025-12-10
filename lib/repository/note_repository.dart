// Import NotesDatabase untuk akses database
import '../database/notes_database.dart';
// Import NoteModel untuk tipe data catatan
import '../models/note_model.dart';

// Deklarasi kelas NoteRepository untuk mengelola operasi database
class NoteRepository {
  // Ambil semua catatan dari database, urut dari terbaru
  Future<List<NoteModel>> getAllNotes() async {
    final db = await NotesDatabase.database; // dapatkan instance database
    final result =
        await db.query('notes', orderBy: 'id DESC'); // query semua data
    return result
        .map((e) => NoteModel.fromMap(e))
        .toList(); // ubah Map jadi NoteModel
  }

  // Tambah catatan baru ke database
  Future<void> createNote(NoteModel note) async {
    final db = await NotesDatabase.database; // dapatkan instance database
    await db.insert('notes', note.toMap()); // insert data catatan
  }

  // Update catatan yang sudah ada di database
  Future<void> updateNote(NoteModel note) async {
    final db = await NotesDatabase.database; // dapatkan instance database
    await db.update(
      'notes', // nama tabel
      note.toMap(), // data baru
      where: 'id = ?', // kondisi update berdasarkan id
      whereArgs: [note.id], // id catatan yang diupdate
    );
  }

  // Hapus catatan dari database berdasarkan id
  Future<void> deleteNote(int id) async {
    final db = await NotesDatabase.database; // dapatkan instance database
    await db.delete('notes', where: 'id = ?', whereArgs: [id]); // hapus data
  }

  // Cari catatan berdasarkan keyword di title atau content
  Future<List<NoteModel>> searchNotes(String keyword) async {
    final db = await NotesDatabase.database; // dapatkan instance database

    final result = await db.query(
      'notes', // nama tabel
      where: 'title LIKE ? OR content LIKE ?', // kondisi pencarian
      whereArgs: ['%$keyword%', '%$keyword%'], // keyword untuk LIKE
      orderBy: 'id DESC', // urut dari terbaru
    );

    return result
        .map((e) => NoteModel.fromMap(e))
        .toList(); // ubah Map jadi NoteModel
  }
}
