<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success" => false, "message" => "DB error"]);
  exit;
}

$user_id  = $_POST['user_id'] ?? '';
$tugas_id = $_POST['tugas_id'] ?? '';

if ($user_id == '' || $tugas_id == '' || !isset($_FILES['file'])) {
  echo json_encode(["success" => false, "message" => "Data tidak lengkap"]);
  exit;
}

$folder = "uploads/";
if (!is_dir($folder)) mkdir($folder);

$filename = time().'_'.basename($_FILES['file']['name']);
$path = $folder.$filename;

if (!move_uploaded_file($_FILES['file']['tmp_name'], $path)) {
  echo json_encode(["success" => false, "message" => "Upload gagal"]);
  exit;
}

// cek sudah pernah kumpul?
$cek = $conn->prepare(
  "SELECT id FROM pengumpulan_tugas WHERE tugas_id=? AND user_id=?"
);
$cek->bind_param("ii", $tugas_id, $user_id);
$cek->execute();
$cek->store_result();

if ($cek->num_rows > 0) {
  // update
  $stmt = $conn->prepare(
    "UPDATE pengumpulan_tugas 
     SET file_path=?, waktu_kumpul=NOW(), status='Sudah Dikumpul'
     WHERE tugas_id=? AND user_id=?"
  );
  $stmt->bind_param("sii", $path, $tugas_id, $user_id);
} else {
  // insert
  $stmt = $conn->prepare(
    "INSERT INTO pengumpulan_tugas (tugas_id, user_id, file_path, status, waktu_kumpul)
     VALUES (?,?,?,'Sudah Dikumpul', NOW())"
  );
  $stmt->bind_param("iis", $tugas_id, $user_id, $path);
}

$stmt->execute();

echo json_encode([
  "success" => true,
  "message" => "Tugas berhasil dikumpulkan"
]);

$stmt->close();
$conn->close();
?>
