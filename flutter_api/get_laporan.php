<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success" => false, "data" => []]);
  exit;
}

$user_id = $_GET['user_id'] ?? '';

if ($user_id == '') {
  echo json_encode(["success" => false, "data" => []]);
  exit;
}

$sql = "SELECT 
          t.id,
          t.deskripsi,
          t.selesai,
          mk.nama_mk AS mata_kuliah
        FROM tugas t
        LEFT JOIN mata_kuliah mk ON t.mata_kuliah_id = mk.id
        WHERE t.user_id = ?
        ORDER BY t.id DESC";

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $user_id);
mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);
$data = [];

while ($row = mysqli_fetch_assoc($result)) {
  $data[] = [
    "id" => (int)$row['id'],
    "deskripsi" => $row['deskripsi'],
    "mataKuliah" => $row['mata_kuliah'],
    "selesai" => $row['selesai'] == 1
  ];
}

echo json_encode([
  "success" => true,
  "data" => $data
]);
