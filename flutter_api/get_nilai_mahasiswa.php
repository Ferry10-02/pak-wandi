<?php
header("Content-Type: application/json; charset=UTF-8");
include "koneksi.php";

$nim = $_GET['nim'] ?? '';
$nim = mysqli_real_escape_string($conn, $nim);

if ($nim === '') {
    echo json_encode([]);
    exit;
}

$sql = "
    SELECT 
        nilai.id_nilai,
        mata_kuliah.nama AS mata_kuliah,
        nilai.nilai_tugas,
        nilai.nilai_uts,
        nilai.nilai_uas,
        nilai.nilai_akhir,
        nilai.grade
    FROM nilai
    JOIN mahasiswa ON nilai.id_mahasiswa = mahasiswa.id_mahasiswa
    JOIN mata_kuliah ON nilai.id_mk = mata_kuliah.id_mk
    WHERE mahasiswa.nim = '$nim'
";

$result = mysqli_query($conn, $sql);

$data = [];
if ($result) {
    while ($row = mysqli_fetch_assoc($result)) {
        $data[] = $row;
    }
}

echo json_encode($data);
