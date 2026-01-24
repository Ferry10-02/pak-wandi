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

$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';

if ($email === '' || $password === '') {
    echo json_encode([
        "success" => false,
        "message" => "Email dan password wajib"
    ]);
    exit;
}

$stmt = mysqli_prepare(
    $conn,
    "SELECT u.*, 
            COALESCE(pm.nim, pd.nidn) as nim,
            COALESCE(pm.jurusan, pd.fakultas) as jurusan,
            pm.semester
     FROM users u
     LEFT JOIN profil_mahasiswa pm ON pm.user_id = u.id
     LEFT JOIN profil_dosen pd ON pd.user_id = u.id
     WHERE u.email=? LIMIT 1"
);
mysqli_stmt_bind_param($stmt, "s", $email);
mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);
$user = mysqli_fetch_assoc($result);

if ($user) {

    $passwordValid =
        password_verify($password, $user['password']) ||
        $password === $user['password'];

    if ($passwordValid) {
        echo json_encode([
            "success" => true,
            "user" => [
                "id" => $user['id'],
                "name" => $user['name'],
                "email" => $user['email'],
                "role" => $user['role'],
                "nim" => $user['nim'],
                "jurusan" => $user['jurusan'],
                "semester" => $user['semester']
            ]
        ]);
    } else {
        echo json_encode([
            "success" => false,
            "message" => "Password salah"
        ]);
    }

} else {
    echo json_encode([
        "success" => false,
        "message" => "Email tidak terdaftar"
    ]);
}
?>
