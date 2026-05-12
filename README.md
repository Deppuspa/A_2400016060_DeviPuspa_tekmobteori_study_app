# Reminder Tugas - Aplikasi Flutter

Aplikasi sederhana untuk mencatat dan mengelola tugas kuliah/harian.

## Fitur
- Home Screen, daftar semua tugas dengan filter (Semua / Belum Selesai / Selesai)
- Tambah Tugas, form tambah tugas baru (judul, deskripsi, deadline, prioritas)
- Detail Tugas, lihat detail, ubah status, edit, atau hapus tugas

## Warna Tema
- Pink soft `#F48FB1` sebagai warna utama
- Background putih kemerahan `#FFF0F5`
- Aksen pink muda `#FCE4EC`

## Struktur File
```
lib/
├── main.dart                     # Entry point aplikasi
├── models/
│   └── tugas.dart                # Model data Tugas
└── screens/
    ├── home_screen.dart          # Screen 1: Daftar Tugas
    ├── tambah_tugas_screen.dart  # Screen 2: Tambah/Edit Tugas
    └── detail_tugas_screen.dart  # Screen 3: Detail Tugas
```

## Cara Menjalankan

### Prasyarat
- Flutter SDK sudah terinstall ([panduan install](https://flutter.dev/docs/get-started/install))
- Android Studio / VS Code dengan plugin Flutter
- Emulator Android / iOS atau device fisik

### Langkah
```bash
# 1. Masuk ke folder project
cd reminder_tugas

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

## Catatan
- Data tugas hanya disimpan di memori (RAM), tidak ada database
- Data akan hilang saat aplikasi ditutup (sesuai requirement)
- Sudah ada 3 contoh data awal untuk demonstrasi