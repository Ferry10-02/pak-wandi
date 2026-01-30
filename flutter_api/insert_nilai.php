<?php
header("Content-Type: application/json");
include "koneksi.php";

try {
    // Insert Mahasiswa
    $mhs_data = [
        ['Ahmad Ridho', '2021001'],
        ['Siti Nurhaliza', '2021002'],
        ['Budi Santoso', '2021003'],
        ['Rani Wijaya', '2021004'],
    ];

    foreach ($mhs_data as $mhs) {
        mysqli_query($conn, "INSERT INTO mahasiswa (nama, nim, jurusan) VALUES ('{$mhs[0]}', '{$mhs[1]}', 'Teknik Informatika') ON DUPLICATE KEY UPDATE nama='{$mhs[0]}'");
    }

    // Insert Nilai
    $nilai_data = [
        [1, 18, 85, 80, 90],     // Ahmad Ridho - v (id_mk=18)
        [2, 18, 92, 88, 95],     // Siti Nurhaliza - v (id_mk=18)
        [3, 19, 78, 75, 80],     // Budi Santoso - komputer (id_mk=19)
        [4, 19, 88, 85, 92],     // Rani Wijaya - komputer (id_mk=19)
    ];

    foreach ($nilai_data as $nilai) {
        $nilai_akhir = ($nilai[2] + $nilai[3] + $nilai[4]) / 3;
        $grade = $nilai_akhir >= 85 ? 'A' : ($nilai_akhir >= 70 ? 'B' : ($nilai_akhir >= 50 ? 'C' : 'D'));
        
        mysqli_query($conn, "INSERT INTO nilai (id_mahasiswa, id_mk, nilai_tugas, nilai_uts, nilai_uas, nilai_akhir, grade) 
        VALUES ('{$nilai[0]}', '{$nilai[1]}', '{$nilai[2]}', '{$nilai[3]}', '{$nilai[4]}', '$nilai_akhir', '$grade')");
    }

    echo json_encode([
        "status" => "success",
        "message" => "Data berhasil ditambahkan",
    ]);
} catch (Exception $e) {
    echo json_encode([
        "status" => "error",
        "message" => $e->getMessage()
    ]);
}
?>
