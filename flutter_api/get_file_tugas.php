<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost","root","","flutter_db");
if (!$conn) {
  echo json_encode([]);
  exit;
}

$id_tugas = $_GET['id_tugas'] ?? 0;

$query = mysqli_query($conn, "
  SELECT id_file, nama_file, file_path, uploaded_at
  FROM file_tugas
  WHERE id_tugas = '$id_tugas'
  ORDER BY uploaded_at DESC
");

$data = [];
while ($row = mysqli_fetch_assoc($query)) {
  $data[] = $row;
}

echo json_encode($data);
