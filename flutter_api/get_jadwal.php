<?php
// ================= CORS =================
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

// ================= PREFLIGHT =================
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// ================= KONEKSI DATABASE =================
$conn = mysqli_connect("127.0.0.1", "root", "", "flutter_db");

if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Koneksi database gagal",
        "data" => []
    ]);
    exit;
}

// ================= VALIDASI USER =================
if (!isset($_GET['user_id']) || $_GET['user_id'] === '') {
    echo json_encode([
        "success" => false,
        "message" => "user_id tidak ditemukan",
        "data" => []
    ]);
    exit;
}

$user_id = (int) $_GET['user_id'];

// ================= QUERY (JOIN WAJIB) =================
$sql = "
SELECT 
    j.id,
    m.nama_mk AS mata_kuliah,
    j.tanggal,
    j.waktu
FROM jadwal_kuliah j
JOIN mata_kuliah m ON j.mata_kuliah_id = m.id
WHERE j.user_id = ?
ORDER BY j.tanggal ASC
";

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $user_id);
mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);

$data = [];
while ($row = mysqli_fetch_assoc($result)) {
    $data[] = $row;
}

// ================= RESPONSE =================
echo json_encode([
    "success" => true,
    "message" => "Data jadwal berhasil diambil",
    "data" => $data
]);

mysqli_stmt_close($stmt);
mysqli_close($conn);
