<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost","root","","flutter_db");
if (!$conn) {
  echo json_encode(["success"=>false]);
  exit;
}

$user_id  = $_POST['user_id'] ?? '';
$name     = $_POST['name'] ?? '';
$nip      = $_POST['nip'] ?? '';
$jurusan  = $_POST['jurusan'] ?? '';
$semester = $_POST['semester'] ?? '';

if ($user_id == '') {
  echo json_encode(["success"=>false]);
  exit;
}

/* ================= UPDATE USERS ================= */
mysqli_query($conn, "
  UPDATE users SET
    name = '$name'
  WHERE id = '$user_id'
");

/* ================= UPDATE PROFIL MAHASISWA ================= */
$cek = mysqli_query(
  $conn,
  "SELECT id FROM profil_mahasiswa WHERE user_id='$user_id'"
);

if (mysqli_num_rows($cek) > 0) {
  mysqli_query($conn, "
    UPDATE profil_mahasiswa SET
      nim='$nip',
      jurusan='$jurusan',
      semester='$semester'
    WHERE user_id='$user_id'
  ");
} else {
  mysqli_query($conn, "
    INSERT INTO profil_mahasiswa (user_id, nim, jurusan, semester)
    VALUES ('$user_id','$nip','$jurusan','$semester')
  ");
}

echo json_encode(["success"=>true]);
