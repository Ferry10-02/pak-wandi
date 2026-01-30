<?php
// ================= CORS (WAJIB UNTUK FLUTTER WEB) =================
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Content-Type: application/json");

// HANDLE PREFLIGHT REQUEST (WAJIB)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// ================= DEBUG MODE =================
error_reporting(E_ALL);
ini_set('display_errors', 1);

// ================= KONEKSI DATABASE =================
$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Koneksi database gagal",
        "error" => mysqli_connect_error()
    ]);
    exit;
}

// ================= QUERY DATA =================
$sql = "SELECT * FROM kalender_akademik ORDER BY tanggal_mulai ASC";
$q = mysqli_query($conn, $sql);

if (!$q) {
    echo json_encode([
        "success" => false,
        "message" => "Query gagal",
        "error" => mysqli_error($conn)
    ]);
    exit;
}

// ================= AMBIL DATA =================
$data = [];
while ($r = mysqli_fetch_assoc($q)) {
    $data[] = $r;
}

// ================= RESPONSE =================
echo json_encode($data);
