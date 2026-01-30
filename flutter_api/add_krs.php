<?php
include "koneksi.php";

$mahasiswa_id = $_POST['mahasiswa_id'];
$mk_id = $_POST['mk_id'];

$cek = mysqli_query($conn, "
  SELECT * FROM krs
  WHERE mahasiswa_id='$mahasiswa_id'
  AND mk_id='$mk_id'
");

if (mysqli_num_rows($cek) > 0) {
  echo json_encode([
    "success" => false,
    "message" => "MK sudah diambil"
  ]);
  exit;
}

mysqli_query($conn, "
  INSERT INTO krs (mahasiswa_id, mk_id)
  VALUES ('$mahasiswa_id', '$mk_id')
");

echo json_encode([
  "success" => true,
  "message" => "MK berhasil diambil"
]);
