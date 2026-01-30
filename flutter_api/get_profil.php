<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success"=>false]);
  exit;
}

$user_id = $_GET['user_id'] ?? '';
$role    = $_GET['role'] ?? ''; // mahasiswa / dosen

if ($user_id == '' || $role == '') {
  echo json_encode(["success"=>false]);
  exit;
}

if ($role == 'mahasiswa') {
  $sql = "SELECT nama, nim, jurusan, semester 
          FROM profil_mahasiswa 
          WHERE user_id = ?";
} else {
  $sql = "SELECT nama, nidn AS nim, prodi AS jurusan, '' AS semester
          FROM profil_dosen 
          WHERE user_id = ?";
}

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $user_id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

$data = mysqli_fetch_assoc($result);

echo json_encode([
  "success" => true,
  "data" => $data
]);
