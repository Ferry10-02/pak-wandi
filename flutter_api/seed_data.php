<?php
header("Content-Type: application/json");
include "koneksi.php";

// Bersihkan data lama (opsional)
// mysqli_query($conn, "DELETE FROM nilai");
// mysqli_query($conn, "DELETE FROM mahasiswa");
// mysqli_query($conn, "DELETE FROM mata_kuliah");

// Insert Mata Kuliah
$mk_data = [
    ['Pemrograman Mobile', 3],
    ['UI/UX Design', 4],
    ['Database', 5],
    ['Web Development', 6],
];

foreach ($mk_data as $mk) {
    mysqli_query($conn, "INSERT INTO mata_kuliah (nama_mk) VALUES ('{$mk[0]}')");
}

// Insert Mahasiswa
$mhs_data = [
    ['Ahmad Ridho', '2021001', 'Pemrograman Mobile'],
    ['Siti Nurhaliza', '2021002', 'UI/UX Design'],
    ['Budi Santoso', '2021003', 'Database'],
    ['Rani Wijaya', '2021004', 'Web Development'],
];

foreach ($mhs_data as $mhs) {
    mysqli_query($conn, "INSERT INTO mahasiswa (nama, nim, mata_kuliah) VALUES ('{$mhs[0]}', '{$mhs[1]}', '{$mhs[2]}')");
}

// Insert Nilai
$nilai_data = [
    [1, 1, 85, 80, 90],
    [2, 2, 92, 88, 95],
    [3, 3, 78, 75, 80],
    [4, 4, 88, 85, 92],
];

foreach ($nilai_data as $nilai) {
    $nilai_akhir = ($nilai[2] + $nilai[3] + $nilai[4]) / 3;
    $grade = $nilai_akhir >= 85 ? 'A' : ($nilai_akhir >= 70 ? 'B' : ($nilai_akhir >= 50 ? 'C' : 'D'));
    
    mysqli_query($conn, "INSERT INTO nilai (id_mahasiswa, id_mk, nilai_tugas, nilai_uts, nilai_uas, nilai_akhir, grade) 
    VALUES ('{$nilai[0]}', '{$nilai[1]}', '{$nilai[2]}', '{$nilai[3]}', '{$nilai[4]}', '$nilai_akhir', '$grade')");
}

echo json_encode([
    "status" => "success",
    "message" => "Sample data berhasil ditambahkan",
    "mata_kuliah" => count($mk_data) . " mata kuliah",
    "mahasiswa" => count($mhs_data) . " mahasiswa",
    "nilai" => count($nilai_data) . " nilai"
]);
?>
