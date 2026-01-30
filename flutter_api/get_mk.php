<?php
// ================= CORS (WAJIB UNTUK FLUTTER WEB) =================
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
header("Content-Type: application/json; charset=UTF-8");

// ================= HANDLE PREFLIGHT =================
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

// ================= VALIDASI USER ID =================
if (!isset($_GET['user_id']) || trim($_GET['user_id']) === '') {
    echo json_encode([
        "success" => false,
        "message" => "user_id tidak ditemukan",
        "data" => []
    ]);
    exit;
}

$user_id = (int) $_GET['user_id'];

// ================= QUERY DATA =================
$sql = "SELECT 
            id,
            kode_mk,
            nama_mk,
            sks
        FROM mata_kuliah
        WHERE user_id = ?
        ORDER BY id DESC";

$stmt = mysqli_prepare($conn, $sql);

if (!$stmt) {
    echo json_encode([
        "success" => false,
        "message" => "Prepare statement gagal",
        "data" => []
    ]);
    exit;
}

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
    "message" => "Data mata kuliah berhasil diambil",
    "data" => $data
]);

mysqli_stmt_close($stmt);
mysqli_close($conn);
?>