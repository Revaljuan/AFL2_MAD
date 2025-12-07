// Import helper database SQLite
import 'db.dart';

// Repository untuk operasi CRUD catatan
// Menghubungkan provider dengan database
class NoteRepository {
  // Mengambil semua catatan dari database
  // Urut berdasarkan ID descending (terbaru di atas)
  Future<List<Map<String, dynamic>>> getAllNotes() async {
    // Ambil instance database
    final db = await NotesDatabase.database;

    // Query semua catatan dari tabel 'notes'
    return db.query('notes', orderBy: 'id DESC');
  }

  // Menambahkan catatan baru ke database
  // Menerima parameter judul dan isi catatan
  Future<void> createNote(String title, String content) async {
    // Ambil instance database
    final db = await NotesDatabase.database;

    // Insert data ke tabel 'notes'
    await db.insert('notes', {'title': title, 'content': content});
  }

  // Mengupdate catatan yang sudah ada berdasarkan ID
  // Menerima parameter ID, judul baru, dan isi baru
  Future<void> updateNote(int id, String title, String content) async {
    // Ambil instance database
    final db = await NotesDatabase.database;

    // Update data di tabel 'notes' sesuai ID
    await db.update(
      'notes',
      {'title': title, 'content': content},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Menghapus catatan dari database berdasarkan ID
  Future<void> deleteNote(int id) async {
    // Ambil instance database
    final db = await NotesDatabase.database;

    // Hapus catatan dari tabel 'notes' sesuai ID
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }

  // Mencari catatan berdasarkan keyword
  // Keyword dicari di judul maupun isi catatan
  Future<List<Map<String, dynamic>>> searchNotes(String keyword) async {
    // Ambil instance database
    final db = await NotesDatabase.database;

    // Query dengan LIKE untuk filter keyword
    return db.query(
      'notes',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%'],
      orderBy: 'id DESC', // Tampilkan catatan terbaru di atas
    );
  }
}
