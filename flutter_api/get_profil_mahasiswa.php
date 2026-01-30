<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
    echo json_encode(["success" => false]);
    exit;
}

$user_id = $_GET['user_id'] ?? '';
$role = $_GET['role'] ?? '';

if ($user_id == '') {
    echo json_encode(["success" => false]);
    exit;
}

if ($role === 'mahasiswa') {
    $sql = "
    SELECT u.name, u.email, pm.nim, pm.jurusan, pm.semester
    FROM users u
    LEFT JOIN profil_mahasiswa pm ON pm.user_id = u.id
    WHERE u.id = ?
    ";
} else {
    $sql = "
    SELECT u.name, u.email, pd.nidn as nim, pd.fakultas as jurusan
    FROM users u
    LEFT JOIN profil_dosen pd ON pd.user_id = u.id
    WHERE u.id = ?
    ";
}

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    echo json_encode([
        "success" => true,
        "data" => [
            "nama" => $row['name'],
            "email" => $row['email'],
            "nim" => $row['nim'] ?? '',
            "jurusan" => $row['jurusan'] ?? '',
            "semester" => $row['semester'] ?? ''
        ]
    ]);
} else {
    echo json_encode(["success" => false]);
}
?>
