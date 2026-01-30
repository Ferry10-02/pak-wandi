<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success"=>false]);
  exit;
}

$user_id  = $_POST['user_id'] ?? '';
$role     = $_POST['role'] ?? '';
$nama     = $_POST['nama'] ?? '';
$nim      = $_POST['nim'] ?? '';
$jurusan  = $_POST['jurusan'] ?? '';
$semester = $_POST['semester'] ?? '';

if ($user_id == '' || $role == '' || $nama == '') {
  echo json_encode(["success"=>false]);
  exit;
}

if ($role == 'mahasiswa') {
  $sql = "UPDATE profil_mahasiswa 
          SET nama=?, nim=?, jurusan=?, semester=? 
          WHERE user_id=?";
  $stmt = mysqli_prepare($conn, $sql);
  mysqli_stmt_bind_param($stmt, "ssssi",
    $nama, $nim, $jurusan, $semester, $user_id
  );
} else {
  $sql = "UPDATE profil_dosen 
          SET nama=?, nidn=?, prodi=? 
          WHERE user_id=?";
  $stmt = mysqli_prepare($conn, $sql);
  mysqli_stmt_bind_param($stmt, "sssi",
    $nama, $nim, $jurusan, $user_id
  );
}

$exec = mysqli_stmt_execute($stmt);

echo json_encode([
  "success" => $exec
]);
