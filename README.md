# DailyNotes App

Aplikasi **DailyNotes** adalah aplikasi catatan harian sederhana yang memungkinkan pengguna untuk membuat, membaca, memperbarui, dan menghapus catatan. Aplikasi ini dibangun menggunakan Flutter dengan **state management Riverpod** dan **SQLite** sebagai database lokal.

---

## 🛠 Tech Stack

- **Frontend:** Flutter  
- **State Management:** Riverpod  
- **Database:** SQLite (via `sqflite`)  
- **IDE / Editor:** VSCode  
- **Languages:** Dart

---

## 🎯 Project Scope

DailyNotes dirancang untuk:

- Menyediakan cara cepat untuk mencatat catatan harian  
- Memungkinkan pengguna mencari catatan berdasarkan kata kunci  
- Memudahkan pengguna untuk menambah, mengedit, dan menghapus catatan  
- Menyimpan data secara lokal menggunakan SQLite, sehingga bisa diakses offline  

---

## 🏠 Halaman Aplikasi

1. **Home Page**
   - Menampilkan daftar catatan  
   - Terdapat **search bar** untuk filter catatan berdasarkan judul  
   - Tombol **+ (FloatingActionButton)** untuk menambah catatan baru  
   - Tombol **edit** untuk mengubah catatan  
   - Tombol **delete** untuk menghapus catatan  

2. **Detail Page (Add / Edit)**
   - Form untuk menambah catatan baru atau mengedit catatan yang sudah ada  
   - Input **Judul** dan **Isi Catatan**  
   - Tombol **save** untuk menyimpan catatan  

---

## ✨ Fitur Utama

- **CRUD Catatan:** Tambah, lihat, edit, hapus catatan  
- **Search Catatan:** Filter catatan berdasarkan keyword di judul atau isi  
- **Offline Storage:** Semua catatan disimpan secara lokal menggunakan SQLite  
- **Responsive UI:** Desain sederhana dan rapi menggunakan tema konsisten  

---

## 🚀 Cara Menjalankan Aplikasi

1. **Clone Repository**
   ```bash
   git clone <repository_url>
   cd daily_notes
2. **Pastikan pubspec.yaml sudah sesuai**
Contoh bagian penting di pubspec.yaml untuk DailyNotes:
name: notes
description: "DailyNotes"
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.3.1 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.5.1
  sqflite: ^2.3.0
  path: ^1.8.3
  cupertino_icons: ^1.0.6

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true

3. **Install Dependencies**
Jalankan perintah berikut agar semua package terpasang sesuai pubspec.yaml:
flutter pub get

4. **Jalankan Aplikasi**
Untuk emulator / simulator:
flutter run

5. **Untuk perangkat fisik**
flutter run -d <device_id>

6. **Build APK / AAB**
Build APK untuk testing:
flutter build apk

Build AAB untuk Google Play Store:
flutter build appbundle

## 📂 Struktur Folder
lib/
├─ colors.dart           # Definisi warna aplikasi
├─ db.dart               # Helper SQLite database
├─ note_provider.dart    # Provider Riverpod untuk state management
├─ note_repository.dart  # Repository untuk CRUD catatan
├─ main.dart             # Entry point & halaman utama aplikasi

## ⚡ Catatan
- Semua state global menggunakan Riverpod agar mudah dikelola dan diperluas
- Database SQLite dikelola melalui helper NotesDatabase agar operasi CRUD konsisten
- UI dibuat dengan Material Design dan tema warna konsisten dari AppColors