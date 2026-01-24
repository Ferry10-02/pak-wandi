<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

include "koneksi.php";

$user_id = $_POST['user_id'] ?? 0;
$role = $_POST['role'] ?? '';
$nama = $_POST['nama'] ?? '';
$nim = $_POST['nim'] ?? '';
$jurusan = $_POST['jurusan'] ?? '';
$semester = $_POST['semester'] ?? '';

if ($user_id == 0) {
    echo json_encode(["success" => false, "message" => "user_id wajib"]);
    exit;
}

// Update users table
$stmt = mysqli_prepare($conn, "UPDATE users SET name=? WHERE id=?");
mysqli_stmt_bind_param($stmt, "si", $nama, $user_id);
if (!mysqli_stmt_execute($stmt)) {
    echo json_encode(["success" => false, "message" => "Gagal update nama: " . mysqli_error($conn)]);
    exit;
}

// Update atau insert profil
if ($role === 'mahasiswa') {
    // Cek apakah sudah ada
    $check = mysqli_query($conn, "SELECT id FROM profil_mahasiswa WHERE user_id = $user_id");
    
    if (mysqli_num_rows($check) > 0) {
        // Update
        $semesterInt = intval($semester);
        $stmt = mysqli_prepare($conn, 
            "UPDATE profil_mahasiswa SET nim=?, jurusan=?, semester=? WHERE user_id=?"
        );
        mysqli_stmt_bind_param($stmt, "ssii", $nim, $jurusan, $semesterInt, $user_id);
    } else {
        // Insert
        $semesterInt = intval($semester);
        $stmt = mysqli_prepare($conn, 
            "INSERT INTO profil_mahasiswa (user_id, nim, jurusan, semester) VALUES (?, ?, ?, ?)"
        );
        mysqli_stmt_bind_param($stmt, "issi", $user_id, $nim, $jurusan, $semesterInt);
    }
} else {
    // Dosen
    $check = mysqli_query($conn, "SELECT id FROM profil_dosen WHERE user_id = $user_id");
    
    if (mysqli_num_rows($check) > 0) {
        // Update
        $stmt = mysqli_prepare($conn, 
            "UPDATE profil_dosen SET nidn=?, fakultas=? WHERE user_id=?"
        );
        mysqli_stmt_bind_param($stmt, "ssi", $nim, $jurusan, $user_id);
    } else {
        // Insert
        $stmt = mysqli_prepare($conn, 
            "INSERT INTO profil_dosen (user_id, nidn, fakultas) VALUES (?, ?, ?)"
        );
        mysqli_stmt_bind_param($stmt, "iss", $user_id, $nim, $jurusan);
    }
}

$profileSuccess = mysqli_stmt_execute($stmt);

if (!$profileSuccess) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Gagal mengupdate profil'
    ]);
    exit;
}

http_response_code(200);
echo json_encode([
    'success' => true,
    'message' => 'Profil berhasil diupdate'
]);
?>
