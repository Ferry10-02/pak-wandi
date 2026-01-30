<?php
header("Content-Type: application/json");
include "koneksi.php";

$query = mysqli_query($conn, "SELECT nim, nama, jurusan, email, mata_kuliah FROM mahasiswa");

$data = [];
while ($row = mysqli_fetch_assoc($query)) {
    $data[] = $row;
}

echo json_encode([
    "status" => true,
    "data" => $data
]);
