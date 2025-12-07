// Import library Flutter utama untuk membangun UI
import 'package:flutter/material.dart';

// Import library Riverpod untuk state management
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import file warna khusus aplikasi
import 'colors.dart';

// Import provider catatan (state global)
import 'note_provider.dart';

// Import helper database SQLite
import 'db.dart';

// ===================================================
// PROVIDER SEARCH TEXT
// ===================================================

// Provider untuk menyimpan teks pencarian catatan
// Digunakan di seluruh aplikasi untuk filter daftar catatan
final searchTextProvider = StateProvider<String>((ref) => '');

// ===================================================
// MAIN
// ===================================================

// Fungsi utama yang dijalankan saat aplikasi mulai
// Membungkus MyApp dengan ProviderScope agar Riverpod bisa bekerja
void main() {
  runApp(const ProviderScope(child: MyApp()));
}

// Widget root aplikasi DailyNotes
// Stateless karena state global ditangani oleh Riverpod
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp sebagai dasar tampilan aplikasi
    return MaterialApp(
      // Menonaktifkan banner debug di kanan atas
      debugShowCheckedModeBanner: false,

      // Tema aplikasi menggunakan AppColors untuk konsistensi
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.white,

        // Konfigurasi AppBar global
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        // Konfigurasi tombol FAB global
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),

        // Skema warna tambahan untuk konsistensi komponen
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          background: AppColors.white,
          surface: AppColors.third,
        ),
      ),

      // Halaman awal aplikasi
      home: const MyHomePage(),
    );
  }
}

// ===================================================
// HOME PAGE
// ===================================================

// Halaman utama aplikasi yang menampilkan daftar catatan
class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

// State halaman utama yang menggunakan Riverpod untuk state management
class _MyHomePageState extends ConsumerState<MyHomePage> {
  // Controller untuk input teks search bar
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();

    // Membaca nilai awal dari provider searchTextProvider
    final initialSearch = ref.read(searchTextProvider);

    // Inisialisasi controller dengan teks awal
    searchController = TextEditingController(text: initialSearch);

    // Listener untuk update provider saat teks search berubah
    searchController.addListener(() {
      ref.read(searchTextProvider.notifier).state = searchController.text;
    });
  }

  @override
  void dispose() {
    // Membersihkan controller saat widget dihapus
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Mengambil daftar catatan dari provider notesProvider
    final notes = ref.watch(notesProvider);

    return Scaffold(
      // AppBar menampilkan judul aplikasi
      appBar: AppBar(
        title: const Text('Daily Notes'),
      ),

      // Tombol FloatingActionButton untuk menambah catatan baru
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigasi ke DetailPage kosong untuk menambah catatan
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DetailPage()),
          ).then((_) =>
              ref.refresh(notesProvider)); // Refresh list setelah kembali
        },
        child: const Icon(Icons.add),
      ),

      // Body utama halaman
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Container(
              // Styling search bar
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
              // Input teks untuk search
              child: TextField(
                controller: searchController,
                style: const TextStyle(
                  color: Color.fromARGB(255, 39, 82, 103),
                ),
                decoration: InputDecoration(
                  hintText: "Cari catatan...",
                  hintStyle: TextStyle(
                    color: AppColors.primary.withOpacity(0.6),
                  ),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: AppColors.primary),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
            ),
          ),

          // List Catatan
          Expanded(
            child: notes.when(
              // Data berhasil dimuat
              data: (list) {
                // Ambil teks search saat ini
                final search = ref.watch(searchTextProvider);

                // Filter daftar catatan berdasarkan teks search
                final filteredList = list
                    .where((item) => (item['title'] ?? '')
                        .toLowerCase()
                        .contains(search.toLowerCase()))
                    .toList();

                // Jika daftar kosong tampilkan pesan
                if (filteredList.isEmpty) {
                  return const Center(
                    child: Text(
                      'Belum ada catatan.',
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }

                // ListView builder untuk menampilkan daftar catatan
                return ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, i) {
                    final item = filteredList[i];

                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary,
                          width: 1.3,
                        ),
                      ),
                      child: ListTile(
                        // Judul catatan
                        title: Text(
                          item['title'] ?? 'Tanpa Judul',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 39, 82, 103),
                          ),
                        ),
                        // Tombol edit & hapus catatan
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Tombol edit
                            IconButton(
                              icon: Icon(Icons.edit, color: AppColors.primary),
                              onPressed: () {
                                // Navigasi ke DetailPage untuk edit
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => DetailPage(note: item)),
                                ).then((_) =>
                                    ref.refresh(notesProvider)); // Refresh list
                              },
                            ),
                            // Tombol hapus
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                // Hapus catatan dari database SQLite
                                final db = await NotesDatabase.database;
                                await db.delete(
                                  'notes',
                                  where: 'id = ?',
                                  whereArgs: [item['id']],
                                );
                                ref.refresh(
                                    notesProvider); // Refresh list setelah hapus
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
              error: (e, s) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================================================
// DETAIL PAGE (ADD / EDIT)
// ===================================================

// Halaman untuk tambah atau edit catatan
class DetailPage extends StatefulWidget {
  // Jika note diberikan, halaman berfungsi sebagai edit
  final Map<String, dynamic>? note;
  const DetailPage({super.key, this.note});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

// State halaman detail catatan
class _DetailPageState extends State<DetailPage> {
  // Controller input judul
  late TextEditingController titleC;

  // Controller input isi catatan
  late TextEditingController contentC;

  @override
  void initState() {
    super.initState();

    // Inisialisasi controller dengan data note jika ada
    titleC = TextEditingController(text: widget.note?['title'] ?? '');
    contentC = TextEditingController(text: widget.note?['content'] ?? '');
  }

  // Fungsi untuk menyimpan catatan ke database
  Future<void> saveNote() async {
    final db = await NotesDatabase.database;

    if (widget.note == null) {
      // INSERT: tambah catatan baru
      await db.insert('notes', {
        'title': titleC.text,
        'content': contentC.text,
      });
    } else {
      // UPDATE: update catatan yang sudah ada
      await db.update(
        'notes',
        {
          'title': titleC.text,
          'content': contentC.text,
        },
        where: 'id = ?',
        whereArgs: [widget.note!['id']],
      );
    }

    // Kembali ke halaman sebelumnya setelah simpan
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar menampilkan judul sesuai mode tambah atau edit
      appBar: AppBar(
        title: Text(widget.note == null ? "Tambah Catatan" : "Edit Catatan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input judul catatan
            TextField(
              controller: titleC,
              decoration: const InputDecoration(
                labelText: "Judul",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Input isi catatan, multi-line
            Expanded(
              child: TextField(
                controller: contentC,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: "Isi Catatan",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
      // Tombol simpan catatan
      floatingActionButton: FloatingActionButton(
        onPressed: saveNote,
        child: const Icon(Icons.save),
      ),
    );
  }
}
