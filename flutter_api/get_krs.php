<?php
include "koneksi.php";

$mahasiswa_id = $_GET['mahasiswa_id'];
$data = [];

$query = mysqli_query($conn, "
  SELECT mata_kuliah.*
  FROM krs
  JOIN mata_kuliah ON krs.mk_id = mata_kuliah.id
  WHERE krs.mahasiswa_id='$mahasiswa_id'
");

while ($row = mysqli_fetch_assoc($query)) {
  $data[] = $row;
}

echo json_encode([
  "success" => true,
  "data" => $data
]);
