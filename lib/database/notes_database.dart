// Import package sqflite untuk database SQLite
import 'package:sqflite/sqflite.dart';
// Import package path untuk menggabungkan path database
import 'package:path/path.dart';

// Deklarasi kelas NotesDatabase untuk mengelola SQLite database
class NotesDatabase {
  // Variabel private untuk menyimpan instance database
  static Database? _db;

  // Getter untuk mendapatkan instance database, membuat baru jika belum ada
  static Future<Database> get database async {
    // Kembalikan database jika sudah dibuat
    if (_db != null) return _db!;
    // Inisialisasi database jika belum ada
    _db = await _initDB();
    return _db!;
  }

  // Method private untuk inisialisasi database
  static Future<Database> _initDB() async {
    // Tentukan path database dengan nama 'notes.db'
    final path = join(await getDatabasesPath(), 'notes.db');

    // Buka database dan buat tabel jika belum ada
    return await openDatabase(
      path,
      version: 1, // versi database
      onCreate: (db, version) async {
        // Buat tabel notes dengan kolom id, title, dan content
        await db.execute('''
        CREATE TABLE notes (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          content TEXT
        )
        ''');
      },
    );
  }
}
