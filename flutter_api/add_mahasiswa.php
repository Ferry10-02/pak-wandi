<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

include "koneksi.php";

// STOP kalau bukan POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode([
        "status" => false,
        "message" => "Gunakan POST"
    ]);
    exit;
}

// Ambil body
$raw = file_get_contents("php://input");

// STOP kalau body kosong
if ($raw === false || trim($raw) === '') {
    echo json_encode([
        "status" => false,
        "message" => "Body kosong"
    ]);
    exit;
}

// Decode JSON
$data = json_decode($raw, true);

// STOP kalau bukan JSON
if (!is_array($data)) {
    echo json_encode([
        "status" => false,
        "message" => "Body harus JSON"
    ]);
    exit;
}

// Ambil data
$nim  = trim($data['nim'] ?? '');
$nama = trim($data['nama'] ?? '');

// Validasi
if ($nim === '' || $nama === '') {
    echo json_encode([
        "status" => false,
        "message" => "NIM dan Nama wajib diisi"
    ]);
    exit;
}

// Escape
$nim  = mysqli_real_escape_string($conn, $nim);
$nama = mysqli_real_escape_string($conn, $nama);

// Cek duplikat
$cek = mysqli_query($conn, "SELECT id FROM mahasiswa WHERE nim='$nim'");
if (mysqli_num_rows($cek) > 0) {
    echo json_encode([
        "status" => false,
        "message" => "NIM sudah ada"
    ]);
    exit;
}

// Insert
$q = mysqli_query(
    $conn,
    "INSERT INTO mahasiswa (nim, nama)
     VALUES ('$nim', '$nama')"
);

if ($q) {
    echo json_encode([
        "status" => true,
        "message" => "Berhasil"
    ]);
} else {
    echo json_encode([
        "status" => false,
        "message" => mysqli_error($conn)
    ]);
}
