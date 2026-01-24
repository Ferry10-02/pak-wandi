<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

// Handle preflight
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// Koneksi DB
$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Koneksi database gagal"
    ]);
    exit;
}

// Ambil data dari Flutter
$name     = trim($_POST['name'] ?? '');
$email    = trim($_POST['email'] ?? '');
$password = trim($_POST['password'] ?? '');
$role     = trim($_POST['role'] ?? 'mahasiswa');
$nim_nip  = trim($_POST['nim_nip'] ?? '');
$jurusan  = trim($_POST['jurusan'] ?? '');
$semester = trim($_POST['semester'] ?? '');

// Validasi
if ($name === '' || $email === '' || $password === '' || $nim_nip === '') {
    echo json_encode([
        "success" => false,
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

// Cek email sudah terdaftar
$cek = $conn->prepare("SELECT id FROM users WHERE email = ?");
$cek->bind_param("s", $email);
$cek->execute();
$cek->store_result();

if ($cek->num_rows > 0) {
    echo json_encode([
        "success" => false,
        "message" => "Email sudah terdaftar"
    ]);
    exit;
}

// Hash password
$hash = password_hash($password, PASSWORD_DEFAULT);

// Insert user
$insert = $conn->prepare(
    "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)"
);
$insert->bind_param("ssss", $name, $email, $hash, $role);

if ($insert->execute()) {
    $user_id = $conn->insert_id;

    // AUTO BUAT PROFIL DENGAN NIM/NIP
    if ($role === 'mahasiswa') {
        $stmt = $conn->prepare(
            "INSERT INTO profil_mahasiswa (user_id, nim, jurusan, semester)
             VALUES (?, ?, ?, ?)"
        );
        $stmt->bind_param("issi", $user_id, $nim_nip, $jurusan, $semester);
        $stmt->execute();
    }

    if ($role === 'dosen') {
        $stmt = $conn->prepare(
            "INSERT INTO profil_dosen (user_id, nidn, fakultas)
             VALUES (?, ?, '')"
        );
        $stmt->bind_param("is", $user_id, $nim_nip);
        $stmt->execute();
    }

    echo json_encode([
        "success" => true,
        "message" => "Registrasi berhasil"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Registrasi gagal"
    ]);
}
?>
