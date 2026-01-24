-- Setup Database Flutter
DROP DATABASE IF EXISTS flutter_db;
CREATE DATABASE flutter_db;
USE flutter_db;

-- Tabel Users
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nip VARCHAR(50),
    jurusan VARCHAR(100),
    semester VARCHAR(10),
    role ENUM('mahasiswa', 'dosen', 'admin') DEFAULT 'mahasiswa',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel Profil Mahasiswa
CREATE TABLE profil_mahasiswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    nim VARCHAR(50) NOT NULL,
    jurusan VARCHAR(100),
    semester VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Tabel Profil Dosen
CREATE TABLE profil_dosen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    nidn VARCHAR(50) NOT NULL,
    fakultas VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Tabel Mata Kuliah
CREATE TABLE mata_kuliah (
    id_mk INT AUTO_INCREMENT PRIMARY KEY,
    nama_mk VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel Mahasiswa
CREATE TABLE mahasiswa (
    id_mahasiswa INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    nim VARCHAR(20) UNIQUE NOT NULL,
    mata_kuliah VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel Nilai
CREATE TABLE nilai (
    id_nilai INT AUTO_INCREMENT PRIMARY KEY,
    id_mahasiswa INT NOT NULL,
    id_mk INT NOT NULL,
    nilai_tugas FLOAT NOT NULL,
    nilai_uts FLOAT NOT NULL,
    nilai_uas FLOAT NOT NULL,
    nilai_akhir FLOAT NOT NULL,
    grade VARCHAR(1),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_mahasiswa) REFERENCES mahasiswa(id_mahasiswa),
    FOREIGN KEY (id_mk) REFERENCES mata_kuliah(id_mk)
);

-- Insert Sample Data - Users
INSERT INTO users (name, email, password, nip, jurusan, semester, role) VALUES 
('ubay', 'ubay5@gmail.com', '$2y$10$smnxsXztlKTNwc92XOAs/uW.jZklcvxc/CgqO9iKrR5.3Z8z.lCiC', '123456789', 'Teknik Informatika', '4', 'dosen'),
('Ahmad Ridho', 'ahmad@student.com', '$2y$10$smnxsXztlKTNwc92XOAs/uW.jZklcvxc/CgqO9iKrR5.3Z8z.lCiC', NULL, NULL, NULL, 'mahasiswa'),
('Siti Nurhaliza', 'siti@student.com', '$2y$10$smnxsXztlKTNwc92XOAs/uW.jZklcvxc/CgqO9iKrR5.3Z8z.lCiC', NULL, NULL, NULL, 'mahasiswa');

-- Insert Profil Mahasiswa
INSERT INTO profil_mahasiswa (user_id, nim, jurusan, semester) VALUES
(2, '2021001', 'Teknik Informatika', '2'),
(3, '2021002', 'Teknik Informatika', '2');

-- Insert Profil Dosen
INSERT INTO profil_dosen (user_id, nidn, fakultas) VALUES
(1, '123456789', 'Fakultas Teknik');

-- Insert Sample Data - Mata Kuliah
INSERT INTO mata_kuliah (nama_mk) VALUES 
('Pemrograman Mobile'),
('UI/UX Design'),
('Database'),
('Web Development');

-- Insert Sample Data - Mahasiswa
INSERT INTO mahasiswa (nama, nim, mata_kuliah) VALUES 
('Ahmad Ridho', '2021001', 'Pemrograman Mobile'),
('Siti Nurhaliza', '2021002', 'UI/UX Design'),
('Budi Santoso', '2021003', 'Database'),
('Rani Wijaya', '2021004', 'Web Development');

-- Insert Sample Data - Nilai
INSERT INTO nilai (id_mahasiswa, id_mk, nilai_tugas, nilai_uts, nilai_uas, nilai_akhir, grade) VALUES 
(1, 1, 85, 80, 90, 85, 'A'),
(2, 2, 92, 88, 95, 91.67, 'A'),
(3, 3, 78, 75, 80, 77.67, 'B'),
(4, 4, 88, 85, 92, 88.33, 'A');
