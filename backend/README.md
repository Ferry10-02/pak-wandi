# Backend API Setup

## 📋 Struktur File Backend
```
backend/
└── api/
    ├── koneksi.php              (Konfigurasi database)
    ├── add_mahasiswa.php        (Tambah mahasiswa)
    ├── add_nilai.php            (Tambah nilai)
    ├── update_nilai.php         (Update nilai)
    ├── delete_nilai.php         (Hapus nilai)
    ├── get_nilai_mahasiswa.php  (Ambil nilai berdasarkan NIM)
    └── get_nilai.php            (Ambil nilai berdasarkan ID mahasiswa)
```

## 🔧 Setup Database

### 1. Buat Database
```sql
CREATE DATABASE flutter_db;
USE flutter_db;
```

### 2. Buat Tabel Mahasiswa
```sql
CREATE TABLE mahasiswa (
    id_mahasiswa INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    nim VARCHAR(20) UNIQUE NOT NULL,
    mata_kuliah VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 3. Buat Tabel Mata Kuliah
```sql
CREATE TABLE mata_kuliah (
    id_mk INT AUTO_INCREMENT PRIMARY KEY,
    nama_mk VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 4. Buat Tabel Nilai
```sql
CREATE TABLE nilai (
    id_nilai INT AUTO_INCREMENT PRIMARY KEY,
    id_mahasiswa INT NOT NULL,
    id_mk INT NOT NULL,
    nilai_tugas FLOAT NOT NULL,
    nilai_uts FLOAT NOT NULL,
    nilai_uas FLOAT NOT NULL,
    nilai_akhir FLOAT NOT NULL,
    grade VARCHAR(1) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_mahasiswa) REFERENCES mahasiswa(id_mahasiswa),
    FOREIGN KEY (id_mk) REFERENCES mata_kuliah(id_mk)
);
```

## 📁 Setup File Backend

1. Copy folder `backend/api` ke htdocs folder (XAMPP/WAMP)
   ```
   C:\xampp\htdocs\flutter_api\  (untuk XAMPP)
   C:\wamp\www\flutter_api\      (untuk WAMP)
   ```

2. Update konfigurasi di `koneksi.php` jika diperlukan:
   ```php
   $servername = "localhost";
   $username = "root";
   $password = ""; // Ganti dengan password MySQL Anda
   $database = "flutter_db";
   ```

## 🔌 Update URL di Flutter App

Di file `lib/api/api_service.dart`, ganti URL sesuai kebutuhan:

- **Localhost (Development)**: `http://localhost/flutter_api`
- **Emulator Android**: `http://10.0.2.2/flutter_api`
- **Device Fisik**: `http://192.168.x.x/flutter_api` (ganti x.x dengan IP PC Anda)

## 🧪 Test API Endpoints

### 1. Tambah Mahasiswa
```bash
POST http://localhost/flutter_api/add_mahasiswa.php
Content-Type: application/json

{
    "nama": "Ahmad Ridho",
    "nim": "2021001",
    "mata_kuliah": "Pemrograman Mobile"
}
```

### 2. Tambah Nilai
```bash
POST http://localhost/flutter_api/add_nilai.php
Content-Type: application/json

{
    "id_mahasiswa": 1,
    "id_mk": 1,
    "nilai_tugas": 85,
    "nilai_uts": 80,
    "nilai_uas": 90
}
```

### 3. Update Nilai
```bash
POST http://localhost/flutter_api/update_nilai.php
Content-Type: application/json

{
    "id_nilai": 1,
    "nilai_tugas": 90,
    "nilai_uts": 85,
    "nilai_uas": 95
}
```

### 4. Hapus Nilai
```bash
POST http://localhost/flutter_api/delete_nilai.php
Content-Type: application/json

{
    "id_nilai": 1
}
```

### 5. Ambil Nilai Mahasiswa
```bash
GET http://localhost/flutter_api/get_nilai_mahasiswa.php?nim=2021001
```

### 6. Ambil Nilai Berdasarkan ID
```bash
GET http://localhost/flutter_api/get_nilai.php?id_mahasiswa=1
```

## ⚠️ Catatan Penting

1. **CORS Enabled**: Semua API sudah diset untuk menerima request dari berbagai origin
2. **SQL Injection Prevention**: Gunakan `mysqli_real_escape_string()` untuk input string
3. **Error Handling**: Setiap endpoint mengembalikan JSON dengan status dan message
4. **Character Encoding**: UTF-8 sudah dikonfigurasi
5. **Validasi Input**: Pastikan input dari Flutter sudah valid sebelum dikirim ke API

## 🚀 Development Server

Untuk menjalankan server lokal:
1. Buka XAMPP/WAMP Control Panel
2. Start Apache dan MySQL
3. Akses API di `http://localhost/flutter_api/`

## 📱 Koneksi dari Flutter

Pastikan di `lib/api/api_service.dart` sudah menggunakan URL yang benar sesuai dengan environment Anda.
