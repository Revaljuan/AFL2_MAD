// Deklarasi kelas NoteModel untuk merepresentasikan data catatan
class NoteModel {
  // ID catatan, bisa null saat membuat catatan baru
  final int? id;

  // Judul catatan, wajib diisi
  final String title;

  // Isi konten catatan, wajib diisi
  final String content;

  // Konstruktor NoteModel, id opsional, title dan content wajib
  NoteModel({this.id, required this.title, required this.content});

  // Factory constructor untuk membuat NoteModel dari Map dari database
  factory NoteModel.fromMap(Map<String, dynamic> json) {
    return NoteModel(
      // Ambil id dari Map
      id: json['id'],
      // Ambil title dari Map
      title: json['title'],
      // Ambil content dari Map
      content: json['content'],
    );
  }

  // Method untuk mengubah NoteModel menjadi Map untuk disimpan ke database
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "content": content,
    };
  }
}
