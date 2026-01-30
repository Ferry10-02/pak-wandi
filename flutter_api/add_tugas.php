
 <?php
 header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
 header("Content-Type: application/json");
 
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

// ================= KONEKSI =================
 $conn = mysqli_connect("localhost", "root", "", "flutter_db");
 if (!$conn) {
    echo json_encode(["success" => false, "message" => "Koneksi gagal"]);
    exit;
 }
 
// ================= AMBIL DATA =================
$user_id        = $_POST['user_id'] ?? '';
$mata_kuliah_id = $_POST['mata_kuliah_id'] ?? '';
$deskripsi      = $_POST['deskripsi'] ?? '';
$tanggal        = $_POST['tanggal'] ?? '';
$waktu          = $_POST['waktu'] ?? '';
 
// ================= VALIDASI =================
if ($user_id === '' || $deskripsi === '') {
    echo json_encode([
        "success" => false,
        "message" => "Data tidak lengkap"
    ]);
    exit;
 }
 
// ================= INSERT =================
$sql = "INSERT INTO tugas 
        (user_id, mata_kuliah_id, deskripsi, tanggal, waktu, selesai)
        VALUES (?, NULLIF(?,''), ?, NULLIF(?,''), NULLIF(?,''), 0)";

$stmt = mysqli_prepare($conn, $sql);

mysqli_stmt_bind_param(
    $stmt,
    "issss",
    $user_id,
    $mata_kuliah_id,
    $deskripsi,
    $tanggal,
    $waktu
);

// ================= EXEC =================
if (mysqli_stmt_execute($stmt)) {
    echo json_encode(["success" => true]);
 } else {
    echo json_encode([
        "success" => false,
        "message" => mysqli_error($conn)
    ]);
 }
 ?>
 