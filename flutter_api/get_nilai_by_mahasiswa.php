<?php
header("Content-Type: application/json");
include "koneksi.php";

// Ambil NIM dari query string
$nim = $_GET['nim'];

$query = mysqli_query($conn, "
    SELECT nilai.id_nilai, mata_kuliah.nama AS mata_kuliah, nilai.nilai_tugas, nilai.nilai_uts, nilai.nilai_uas, nilai.nilai_akhir, nilai.grade
    FROM nilai
    JOIN mahasiswa ON nilai.id_mahasiswa = mahasiswa.id_mahasiswa
    JOIN mata_kuliah ON nilai.id_mk = mata_kuliah.id_mk
    WHERE mahasiswa.nim = '$nim'
");

$data = [];

while ($row = mysqli_fetch_assoc($query)) {
    $data[] = $row;
}

echo json_encode($data);
?>
