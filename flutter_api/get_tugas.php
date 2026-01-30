<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");
header("Content-Type: application/json; charset=UTF-8");

// Error handling
ini_set('display_errors', 0);
error_reporting(E_ALL);

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

try {
    // Koneksi database
    $conn = mysqli_connect("127.0.0.1", "root", "", "flutter_db");

    if (!$conn) {
        http_response_code(500);
        echo json_encode([
            "success" => false,
            "message" => "Koneksi database gagal: " . mysqli_connect_error(),
            "data" => []
        ]);
        exit;
    }

    // Set charset
    mysqli_set_charset($conn, "utf8mb4");

    // Ambil user_id dari parameter GET
    $user_id = isset($_GET['user_id']) ? intval($_GET['user_id']) : 0;

    if ($user_id <= 0) {
        http_response_code(400);
        echo json_encode([
            "success" => false,
            "message" => "user_id tidak valid",
            "data" => []
        ]);
        exit;
    }

    // Menyiapkan query SQL dengan prepared statement
    $sql = "
      SELECT
        t.id,
        t.judul,
        t.deadline,
        t.status,
        m.nama_mk
      FROM tugas t
      LEFT JOIN mata_kuliah m ON t.mata_kuliah_id = m.id
      WHERE t.user_id = ?
      ORDER BY t.deadline ASC
    ";

    $stmt = mysqli_prepare($conn, $sql);
    if ($stmt === false) {
        http_response_code(500);
        echo json_encode([
            "success" => false,
            "message" => "Prepare statement error: " . mysqli_error($conn),
            "data" => []
        ]);
        exit;
    }

    // Bind parameter user_id ke query
    mysqli_stmt_bind_param($stmt, "i", $user_id);

    // Eksekusi query
    mysqli_stmt_execute($stmt);

    // Ambil hasilnya
    $result = mysqli_stmt_get_result($stmt);
    if (!$result) {
        http_response_code(500);
        echo json_encode([
            "success" => false,
            "message" => "Query error: " . mysqli_error($conn),
            "data" => []
        ]);
        exit;
    }

    $data = [];
    while ($row = mysqli_fetch_assoc($result)) {
        $data[] = $row;
    }

    http_response_code(200);
    echo json_encode([
        "success" => true,
        "message" => "Data tugas berhasil diambil",
        "data" => $data
    ]);

    // Menutup koneksi
    mysqli_close($conn);

} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "Error: " . $e->getMessage(),
        "data" => []
    ]);
}
?>
