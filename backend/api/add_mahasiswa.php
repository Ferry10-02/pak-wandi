<?php
header("Content-Type: application/json");
include "koneksi.php";

$data = json_decode(file_get_contents("php://input"), true);

$nama = mysqli_real_escape_string($conn, $data['nama']);
$nim = mysqli_real_escape_string($conn, $data['nim']);
$mata_kuliah = mysqli_real_escape_string($conn, $data['mata_kuliah']);

$query = mysqli_query(
    $conn,
    "INSERT INTO mahasiswa (nama, nim, mata_kuliah) 
    VALUES ('$nama', '$nim', '$mata_kuliah')"
);

if ($query) {
    echo json_encode(["status" => "success", "message" => "Mahasiswa berhasil ditambahkan"]);
} else {
    echo json_encode(["status" => "error", "message" => "Terjadi kesalahan saat menambahkan mahasiswa: " . mysqli_error($conn)]);
}
?>
