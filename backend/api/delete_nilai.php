<?php
header("Content-Type: application/json");
include "koneksi.php";

$data = json_decode(file_get_contents("php://input"), true);

// Ambil ID nilai yang ingin dihapus
$id_nilai = intval($data['id_nilai']);

$query = mysqli_query($conn, "DELETE FROM nilai WHERE id_nilai = '$id_nilai'");

if ($query) {
    echo json_encode(["status" => "success", "message" => "Data nilai berhasil dihapus."]);
} else {
    echo json_encode(["status" => "error", "message" => "Terjadi kesalahan saat menghapus data: " . mysqli_error($conn)]);
}
?>
