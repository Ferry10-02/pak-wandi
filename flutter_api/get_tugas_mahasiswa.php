<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

// handle preflight
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// koneksi DB
$conn = mysqli_connect("localhost","root","","flutter_db");
if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Koneksi database gagal"
    ]);
    exit;
}

// validasi user_id
$user_id = $_GET['user_id'] ?? '';
if ($user_id === '') {
    echo json_encode([
        "success" => false,
        "message" => "user_id tidak dikirim"
    ]);
    exit;
}

$sql = "
SELECT 
  t.id,
  t.deskripsi,
  t.tanggal,
  IF(pt.id IS NULL,'Belum Dikumpul','Sudah Dikumpul') AS status,
  pt.nilai
FROM tugas t
LEFT JOIN pengumpulan_tugas pt
  ON pt.tugas_id = t.id 
  AND pt.user_id = ?
ORDER BY t.tanggal ASC
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode([
    "success" => true,
    "data" => $data
]);
