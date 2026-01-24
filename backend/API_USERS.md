# Database & API Setup

## ✅ Tabel Users Baru
Tabel `users` telah ditambahkan dengan struktur:
- `id` (INT, PRIMARY KEY)
- `name` (VARCHAR 100)
- `email` (VARCHAR 100, UNIQUE)
- `password` (VARCHAR 255, hashed)
- `nip` (VARCHAR 50)
- `jurusan` (VARCHAR 100)
- `semester` (VARCHAR 10)
- `role` (ENUM: mahasiswa, dosen, admin)

## ✅ API Endpoints Baru

### 1. Login
**File:** `api/login.php`
**Method:** POST
**Parameters:**
- `email` (string)
- `password` (string)

**Response:**
```json
{
  "success": true,
  "user": {
    "id": 22,
    "name": "ubay",
    "email": "ubay5@gmail.com",
    "role": "dosen"
  }
}
```

### 2. Get User Profile
**File:** `api/get_user_profile.php`
**Method:** GET
**Parameters:**
- `user_id` (int)

**Response:**
```json
{
  "success": true,
  "user": {
    "id": 22,
    "name": "ubay",
    "email": "ubay5@gmail.com",
    "nip": "123456789",
    "jurusan": "Teknik Informatika",
    "semester": "4",
    "role": "dosen"
  }
}
```

### 3. Update User Profile
**File:** `api/update_user_profile.php`
**Method:** POST
**Parameters:**
- `user_id` (int)
- `name` (string)
- `nip` (string)
- `jurusan` (string)
- `semester` (string)

**Response:**
```json
{
  "success": true,
  "message": "Profil berhasil diupdate"
}
```

## 📝 Sample Data
Tabel users sudah berisi data:
1. **Ubay (Dosen)**
   - Email: ubay5@gmail.com
   - Password: password (hashed dengan bcrypt)
   - NIP: 123456789
   - Jurusan: Teknik Informatika
   - Semester: 4

2. **Ahmad Ridho (Mahasiswa)**
   - Email: ahmad@student.com
   - Password: password
   - NIM: 2021001

3. **Siti Nurhaliza (Mahasiswa)**
   - Email: siti@student.com
   - Password: password
   - NIM: 2021002

## 🔄 Flutter Changes
- **profil_page.dart** sekarang fetch data dari API endpoint
- Data ditampilkan sesuai database user yang login
- Save data akan update langsung ke database

## ⚙️ Setup Database
Jalankan file `setup.sql` untuk membuat database dan table users dengan data sample.
