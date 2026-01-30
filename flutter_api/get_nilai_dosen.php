<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "koneksi.php";

$q = mysqli_query($conn, "
  SELECT 
    m.id,
    m.nama,
    m.nim,
    mk.nama_mk AS mata_kuliah,
    n.id_nilai,
    n.nilai_tugas,
    n.nilai_uts,
    n.nilai_uas,
    n.nilai_akhir,
    n.grade
  FROM mahasiswa m
  LEFT JOIN nilai n ON m.id = n.id_mahasiswa
  LEFT JOIN mata_kuliah mk ON n.id_mk = mk.id
");

$data = [];

if (!$q) {
  echo json_encode([
    'status' => false,
    'error' => mysqli_error($conn)
  ]);
  exit;
}

while ($r = mysqli_fetch_assoc($q)) {
  $data[] = $r;
}

echo json_encode($data);
