<?php
// ================= HEADER & CORS =================
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

// ================= HANDLE OPTIONS =================
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// ================= KONEKSI DB =================
$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Koneksi database gagal"
    ]);
    exit;
}

// ================= VALIDASI INPUT =================
$id = $_POST['id'] ?? '';

if ($id === '') {
    echo json_encode([
        "success" => false,
        "message" => "ID tidak boleh kosong"
    ]);
    exit;
}

// ================= DELETE DATA =================
$stmt = mysqli_prepare(
    $conn,
    "DELETE FROM mata_kuliah WHERE id = ?"
);
mysqli_stmt_bind_param($stmt, "i", $id);

if (mysqli_stmt_execute($stmt)) {
    echo json_encode([
        "success" => true,
        "message" => "Mata kuliah berhasil dihapus"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => mysqli_error($conn)
    ]);
}
