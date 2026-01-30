<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");

$dosen_id = $_GET['dosen_id'] ?? '';

if ($dosen_id == '') {
  echo json_encode(["success" => false, "message" => "dosen_id diperlukan"]);
  exit;
}

$query = $conn->prepare("SELECT id, judul, deskripsi, deadline, nilai_max FROM tugas WHERE dosen_id=?");
$query->bind_param("i", $dosen_id);
$query->execute();
$result = $query->get_result();

$tugas = [];
while ($row = $result->fetch_assoc()) {
  $tugas[] = $row;
}

echo json_encode(["success" => true, "data" => $tugas]);
$query->close();
$conn->close();
?>
