<?php
include "koneksi.php";

$data = [];

$query = mysqli_query($conn, "
  SELECT mata_kuliah.*, users.nama AS nama_dosen
  FROM mata_kuliah
  JOIN users ON mata_kuliah.user_id = users.id
");

while ($row = mysqli_fetch_assoc($query)) {
  $data[] = $row;
}

echo json_encode([
  "success" => true,
  "data" => $data
]);
