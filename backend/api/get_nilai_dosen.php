<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");
include "koneksi.php";

try {
    $q = mysqli_query($conn,"
      SELECT 
        m.id,
        m.nama, 
        m.nim,
        COALESCE(n.id_nilai, 0) as id_nilai,
        COALESCE(mk.nama_mk, '-') as mata_kuliah,
        COALESCE(n.nilai_tugas, 0) as nilai_tugas, 
        COALESCE(n.nilai_uts, 0) as nilai_uts, 
        COALESCE(n.nilai_uas, 0) as nilai_uas,
        COALESCE(n.nilai_akhir, 0) as nilai_akhir, 
        COALESCE(n.grade, '-') as grade
      FROM mahasiswa m
      LEFT JOIN nilai n ON m.id = n.id_mahasiswa
      LEFT JOIN mata_kuliah mk ON n.id_mk = mk.id
    ");

    if (!$q) {
        throw new Exception(mysqli_error($conn));
    }

    $data = [];
    while($r = mysqli_fetch_assoc($q)){
        $data[] = $r;
    }

    echo json_encode($data);
} catch (Exception $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>
