<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

include "koneksi.php";

/* ================= AMBIL DATA ================= */
$user_id = $_POST['user_id'] ?? '';
$kode_mk = $_POST['kode_mk'] ?? '';
$nama_mk = $_POST['nama_mk'] ?? '';
$sks     = $_POST['sks'] ?? '';

/* ================= VALIDASI ================= */
if ($user_id === '' || $kode_mk === '' || $nama_mk === '' || $sks === '') {
    echo json_encode([
        "success" => false,
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

/* ================= FIX TYPE DATA ================= */
$user_id = intval($user_id);
$sks     = intval($sks); // 🔥 WAJIB, BIAR GA JADI 0

/* ================= QUERY ================= */
$stmt = mysqli_prepare(
    $conn,
    "INSERT INTO mata_kuliah (user_id, kode_mk, nama_mk, sks)
     VALUES (?, ?, ?, ?)"
);

mysqli_stmt_bind_param(
    $stmt,
    "issi",
    $user_id,
    $kode_mk,
    $nama_mk,
    $sks
);

/* ================= EKSEKUSI ================= */
if (mysqli_stmt_execute($stmt)) {
    echo json_encode([
        "success" => true,
        "message" => "Mata kuliah berhasil ditambahkan"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => mysqli_error($conn)
    ]);
}
