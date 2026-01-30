-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 25 Jan 2026 pada 07.57
-- Versi server: 8.4.3
-- Versi PHP: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `flutter_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `file_tugas`
--

CREATE TABLE `file_tugas` (
  `id_file` int NOT NULL,
  `id_tugas` int DEFAULT NULL,
  `nama_file` varchar(100) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime DEFAULT NULL,
  `tipe_file` varchar(20) DEFAULT NULL,
  `path_file` varchar(255) DEFAULT NULL,
  `tanggal_upload` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `file_tugas`
--

INSERT INTO `file_tugas` (`id_file`, `id_tugas`, `nama_file`, `file_path`, `uploaded_at`, `tipe_file`, `path_file`, `tanggal_upload`) VALUES
(1, 1, 'contoh_tugas.pdf', 'uploads/contoh_tugas.pdf', '2026-01-19 11:46:52', 'pdf', 'uploads/contoh_tugas.pdf', '2026-01-19 00:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal_kuliah`
--

CREATE TABLE `jadwal_kuliah` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `mata_kuliah_id` int NOT NULL,
  `tanggal` date NOT NULL,
  `waktu` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `jadwal_kuliah`
--

INSERT INTO `jadwal_kuliah` (`id`, `user_id`, `mata_kuliah_id`, `tanggal`, `waktu`) VALUES
(8, 22, 18, '2026-01-25', '08:00:00'),
(9, 25, 22, '2026-01-26', '08:00:00'),
(10, 25, 22, '2026-01-27', '10:00:00'),
(11, 25, 23, '2026-01-28', '13:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kalender_akademik`
--

CREATE TABLE `kalender_akademik` (
  `id_kalender` int NOT NULL,
  `judul_event` varchar(100) DEFAULT NULL,
  `deskripsi` text,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `jenis` enum('UTS','UAS','Libur','Deadline','Event') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `kalender_akademik`
--

INSERT INTO `kalender_akademik` (`id_kalender`, `judul_event`, `deskripsi`, `tanggal_mulai`, `tanggal_selesai`, `jenis`) VALUES
(1, 'UTS', 'Ujian Tengah Semester', '2026-04-10', '2026-04-15', 'UTS');

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs`
--

CREATE TABLE `krs` (
  `id` int NOT NULL,
  `mahasiswa_id` int DEFAULT NULL,
  `mk_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int NOT NULL,
  `nim` varchar(20) DEFAULT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `jurusan` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mata_kuliah` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `nim`, `nama`, `jurusan`, `email`, `mata_kuliah`) VALUES
(1, '14012300096', 'Ahmad Ubaidillah', 'Ilmu Komputer', NULL, 'Pemograman Berbasis Platform 2'),
(2, '14012300042', 'Syahrulroza Arizky', 'Ilmu Komputer', NULL, 'Pemograman Berbasis Platform 2'),
(3, '14012300095', 'Ferry Efransyah', 'Ilmu Komputer', NULL, 'Pemograman Berbasis Platform 2'),
(4, '14012300078', 'rizki rurjaman', 'Ilmu Komputer', NULL, 'Pemograman Berbasis Platform 2'),
(9, '', '', NULL, NULL, ''),
(47, '14012300056', 'dzaki', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `kode_mk` varchar(20) DEFAULT NULL,
  `nama_mk` varchar(100) DEFAULT NULL,
  `sks` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`id`, `user_id`, `kode_mk`, `nama_mk`, `sks`) VALUES
(18, 22, 'v', 'b', 3),
(19, 22, '34', 'komputer', 2),
(21, 22, '1', 'pemograman berbasis platfrom 2', 3),
(22, 25, 'CS101', 'Pemrograman Dasar', 3),
(23, 25, 'CS201', 'Struktur Data', 3),
(24, 25, 'CS301', 'Database', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` int NOT NULL,
  `id_mahasiswa` int DEFAULT NULL,
  `id_mk` int DEFAULT NULL,
  `nilai_tugas` float DEFAULT NULL,
  `nilai_uts` float DEFAULT NULL,
  `nilai_uas` float DEFAULT NULL,
  `nilai_akhir` float DEFAULT NULL,
  `grade` char(2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `nilai`
--

INSERT INTO `nilai` (`id_nilai`, `id_mahasiswa`, `id_mk`, `nilai_tugas`, `nilai_uts`, `nilai_uas`, `nilai_akhir`, `grade`) VALUES
(2, 1, 18, 85, 80, 90, 85, 'A'),
(3, 2, 18, 99, 88, 95, 94, 'A'),
(4, 3, 19, 78, 75, 80, 77.6667, 'B'),
(5, 4, 19, 88, 85, 92, 88.3333, 'A');

-- --------------------------------------------------------

--
-- Struktur dari tabel `profil`
--

CREATE TABLE `profil` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `nim` varchar(30) DEFAULT NULL,
  `jurusan` varchar(100) DEFAULT NULL,
  `semester` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `profil_dosen`
--

CREATE TABLE `profil_dosen` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `nidn` varchar(30) DEFAULT NULL,
  `fakultas` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `profil_dosen`
--

INSERT INTO `profil_dosen` (`id`, `user_id`, `nidn`, `fakultas`) VALUES
(1, 22, '14012300095', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `profil_mahasiswa`
--

CREATE TABLE `profil_mahasiswa` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `nim` varchar(30) DEFAULT NULL,
  `jurusan` varchar(100) DEFAULT NULL,
  `semester` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `profil_mahasiswa`
--

INSERT INTO `profil_mahasiswa` (`id`, `user_id`, `nim`, `jurusan`, `semester`) VALUES
(7, 19, '14012300095', '', ''),
(8, 20, '14012300095', '', ''),
(11, 25, '14012300095', '', ''),
(12, 26, '14012300095', '', ''),
(13, 27, '14012300095', '', ''),
(14, 28, '14012300095', '', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tugas`
--

CREATE TABLE `tugas` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `mata_kuliah_id` int DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `tanggal` date DEFAULT NULL,
  `selesai` tinyint(1) DEFAULT '0',
  `waktu` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tugas`
--

INSERT INTO `tugas` (`id`, `user_id`, `mata_kuliah_id`, `deskripsi`, `tanggal`, `selesai`, `waktu`) VALUES
(1, 1, 3, 'Tugas UAS pak wandi', '2026-01-20', 1, NULL),
(2, 1, NULL, 'tugas pak hamdan', '2026-01-18', 1, NULL),
(3, 1, NULL, 'n', '2026-01-18', 1, NULL),
(4, 1, NULL, 'ggggg', '2026-01-20', 1, NULL),
(5, 1, NULL, 'b', '2026-01-18', 1, NULL),
(6, 1, NULL, 'n', '2026-01-18', 1, NULL),
(7, 1, NULL, 'n', '2026-01-18', 1, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('mahasiswa','dosen') DEFAULT 'mahasiswa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`) VALUES
(1, NULL, 'ferryefransyah108@gmail.com', '$2y$10$uuxQaniZeqr8VWxsWluE3OazFLfz/zEwOWfC3Uk25jeeMhynmkIPK', 'mahasiswa'),
(2, 'PAK WANDI', 'pakwandi@universitasbinabangsa.ac.id', '123', 'dosen'),
(19, 'ferry123', 'ferry@gmail.com', '$2y$10$gDb0iX4F5FetjIOFHJCpvuiw993W6levxi3HXchTNK20pLegwL0Vm', 'mahasiswa'),
(20, 'ferryganteng', 'ferryefransyah120@gmail.com', '$2y$10$VVobpjrpejHH2kaBKIra0O.vj106KXzYdIZZLIVWWKK5dzD8CXHV.', 'mahasiswa'),
(22, 'ubay', 'ubay5@gmail.com', '$2y$10$mnxsXzitkTNwc92XOAs//uW.jZkicvxc/CgoqO9iKrR0m1ouRnkgG', 'dosen'),
(23, 'andrew', 'andrew@gmail.com', '$2y$10$IDxRvmjvLH2golxd5bjOkuChUdksBnZoQ4AzcE5QQ0g.sKMFebHae', 'dosen'),
(24, 'roza', 'roza@gmail.com', '$2y$10$T2fRpxB69F21..7TKduYlO4HEgfFF/4d7gRqJU2khnkGWnb6Zqyzi', 'mahasiswa'),
(25, 'ferry', 'ferry12@gmail.com', '$2y$10$8s1zHmSi0RnkPy98SoIjYu6teyTwWT8FvqL4YkRqtdF0e/Qo03gxG', 'mahasiswa'),
(26, 'ferry', 'roza1@gmail.com', '$2y$10$Nbfz9kD5gIPMDpKCQ/Y55unTTMLKvY15ojoGAdhA6slOGGGFI9IHu', 'mahasiswa'),
(27, 'uby', 'ubay00@gmail.com', '$2y$10$VbBCUzG2kmof/4.NruuVpuQznu0F0HylESALtvp22SrFQL74QmyKC', 'mahasiswa'),
(28, 'ferry', 'ferryefransyah17@gmail.com', '$2y$10$cbWT3bp0wGQHCY6.Ojs6DORGj8IK2euk/P3zQN9jk1ix7v2V2edsi', 'mahasiswa');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `file_tugas`
--
ALTER TABLE `file_tugas`
  ADD PRIMARY KEY (`id_file`),
  ADD KEY `id_tugas` (`id_tugas`);

--
-- Indeks untuk tabel `jadwal_kuliah`
--
ALTER TABLE `jadwal_kuliah`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kalender_akademik`
--
ALTER TABLE `kalender_akademik`
  ADD PRIMARY KEY (`id_kalender`);

--
-- Indeks untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nim` (`nim`);

--
-- Indeks untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `id_mahasiswa` (`id_mahasiswa`),
  ADD KEY `id_mk` (`id_mk`);

--
-- Indeks untuk tabel `profil`
--
ALTER TABLE `profil`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `profil_dosen`
--
ALTER TABLE `profil_dosen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `profil_mahasiswa`
--
ALTER TABLE `profil_mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `tugas`
--
ALTER TABLE `tugas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `file_tugas`
--
ALTER TABLE `file_tugas`
  MODIFY `id_file` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `jadwal_kuliah`
--
ALTER TABLE `jadwal_kuliah`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `kalender_akademik`
--
ALTER TABLE `kalender_akademik`
  MODIFY `id_kalender` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `krs`
--
ALTER TABLE `krs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id_nilai` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `profil`
--
ALTER TABLE `profil`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `profil_dosen`
--
ALTER TABLE `profil_dosen`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `profil_mahasiswa`
--
ALTER TABLE `profil_mahasiswa`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `tugas`
--
ALTER TABLE `tugas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `file_tugas`
--
ALTER TABLE `file_tugas`
  ADD CONSTRAINT `file_tugas_ibfk_1` FOREIGN KEY (`id_tugas`) REFERENCES `tugas` (`id`);

--
-- Ketidakleluasaan untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `mata_kuliah_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id`),
  ADD CONSTRAINT `nilai_ibfk_2` FOREIGN KEY (`id_mk`) REFERENCES `mata_kuliah` (`id`);

--
-- Ketidakleluasaan untuk tabel `profil_dosen`
--
ALTER TABLE `profil_dosen`
  ADD CONSTRAINT `profil_dosen_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `profil_mahasiswa`
--
ALTER TABLE `profil_mahasiswa`
  ADD CONSTRAINT `profil_mahasiswa_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tugas`
--
ALTER TABLE `tugas`
  ADD CONSTRAINT `tugas_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
