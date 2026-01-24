<?php
header("Content-Type: application/json");
include "koneksi.php";

$data = json_decode(file_get_contents("php://input"), true);

// Ambil data dari request
$id_nilai = intval($data['id_nilai']);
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

// Query untuk update data nilai
$query = mysqli_query(
    $conn,
    "UPDATE nilai 
    SET nilai_tugas='$nilai_tugas', nilai_uts='$nilai_uts', nilai_uas='$nilai_uas', nilai_akhir='$nilai_akhir', grade='$grade'
    WHERE id_nilai='$id_nilai'"
);

if ($query) {
    echo json_encode(["status" => "success", "message" => "Data nilai berhasil diperbarui."]);
} else {
    echo json_encode(["status" => "error", "message" => "Terjadi kesalahan saat memperbarui data: " . mysqli_error($conn)]);
}
?>
