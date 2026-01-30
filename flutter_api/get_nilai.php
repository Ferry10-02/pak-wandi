<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "koneksi.php";

$id_mahasiswa = intval($_GET['id_mahasiswa'] ?? 0);

if ($id_mahasiswa <= 0) {
    echo json_encode([]);
    exit;
}

$q = mysqli_query($conn,"
  SELECT m.nama_mk, n.nilai_akhir, n.grade
  FROM nilai n
  JOIN mata_kuliah m ON n.id_mk = m.id_mk
  WHERE n.id_mahasiswa = '$id_mahasiswa'
");

$data = [];
if ($q) {
    while($r = mysqli_fetch_assoc($q)){
        $data[] = $r;
    }
}

echo json_encode($data);
?>
