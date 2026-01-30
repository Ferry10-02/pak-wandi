<?php
header("Content-Type: application/json");
include "koneksi.php";

$data = json_decode(file_get_contents("php://input"), true);

// Ambil data dari request
$id_mahasiswa = intval($data['id_mahasiswa']);
$id_mk = intval($data['id_mk']);
$nilai_tugas = floatval($data['nilai_tugas']);
$nilai_uts = floatval($data['nilai_uts']);
$nilai_uas = floatval($data['nilai_uas']);

// Menghitung nilai_akhir dan grade
$nilai_akhir = ($nilai_tugas + $nilai_uts + $nilai_uas) / 3;
$grade = '';

if ($nilai_akhir >= 85) {
    $grade = 'A';
} elseif ($nilai_akhir >= 70) {
    $grade = 'B';
} elseif ($nilai_akhir >= 50) {
    $grade = 'C';
} else {
    $grade = 'D';
}

// Query untuk memasukkan data nilai ke database
$query = mysqli_query(
    $conn,
    "INSERT INTO nilai (id_mahasiswa, id_mk, nilai_tugas, nilai_uts, nilai_uas, nilai_akhir, grade) 
    VALUES ('$id_mahasiswa', '$id_mk', '$nilai_tugas', '$nilai_uts', '$nilai_uas', '$nilai_akhir', '$grade')"
);

if ($query) {
    echo json_encode(["status" => "success", "message" => "Data nilai berhasil disimpan."]);
} else {
    echo json_encode(["status" => "error", "message" => "Terjadi kesalahan saat menyimpan data: " . mysqli_error($conn)]);
}
?>
