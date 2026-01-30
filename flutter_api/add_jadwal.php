<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

// ================= PREFLIGHT =================
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// ================= KONEKSI DATABASE =================
$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Koneksi database gagal"
    ]);
    exit;
}

// ================= VALIDASI METHOD =================
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode([
        "success" => false,
        "message" => "Method harus POST"
    ]);
    exit;
}

// ================= AMBIL DATA (SESUAI FLUTTER) =================
$user_id        = $_POST['user_id'] ?? '';
$mata_kuliah_id = $_POST['mata_kuliah_id'] ?? '';
$tanggal        = $_POST['tanggal'] ?? '';
$waktu          = $_POST['waktu'] ?? '';

// ================= VALIDASI DATA =================
if (
    $user_id === '' ||
    $mata_kuliah_id === '' ||
    $tanggal === '' ||
    $waktu === ''
) {
    echo json_encode([
        "success" => false,
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

// ================= INSERT DATA =================
$sql = "INSERT INTO jadwal_kuliah 
        (user_id, mata_kuliah_id, tanggal, waktu)
        VALUES (?, ?, ?, ?)";

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param(
    $stmt,
    "iiss",
    $user_id,
    $mata_kuliah_id,
    $tanggal,
    $waktu
);

$exec = mysqli_stmt_execute($stmt);

// ================= RESPONSE =================
echo json_encode([
    "success" => $exec,
    "message" => $exec
        ? "Jadwal berhasil ditambahkan"
        : "Gagal menambahkan jadwal"
]);
