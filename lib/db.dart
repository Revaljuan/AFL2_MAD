// Import library sqflite untuk operasi database SQLite
import 'package:sqflite/sqflite.dart';

// Import library path untuk manipulasi path file database
import 'package:path/path.dart';

// Helper class untuk mengelola database catatan
class NotesDatabase {
  // Instance database tunggal (singleton)
  static Database? _db;

  // Getter untuk mengambil instance database
  // Jika database belum diinisialisasi, panggil _initDB()
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  // Inisialisasi database
  // Membuat file database baru jika belum ada
  static Future<Database> _initDB() async {
    // Tentukan path file database
    final path = join(await getDatabasesPath(), 'notes.db');

    // Buka atau buat database
    return await openDatabase(
      path,
      version: 1, // Versi database
      onCreate: (db, version) async {
        // Eksekusi query untuk membuat tabel 'notes'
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

  // Fungsi untuk mengambil semua catatan
  static Future<List<Map<String, dynamic>>> getNotes() async {
    // Ambil instance database
    final db = await database;

    // Query seluruh catatan dari tabel 'notes'
    return db.query('notes');
  }
}
