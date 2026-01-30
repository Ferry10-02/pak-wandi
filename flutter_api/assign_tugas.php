
<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success" => false, "message" => "DB error"]);
  exit;
}

$tugas_id = $_POST['tugas_id'] ?? '';
$mk_id = $_POST['mk_id'] ?? '';

if ($tugas_id == '' || $mk_id == '') {
  echo json_encode(["success" => false, "message" => "Data tidak lengkap"]);
  exit;
}

// Ambil semua mahasiswa yang mengambil MK ini
$mhs_query = $conn->prepare("
  SELECT DISTINCT user_id FROM krs WHERE mk_id = ?
");
$mhs_query->bind_param("i", $mk_id);
$mhs_query->execute();
$mhs_result = $mhs_query->get_result();

$count = 0;
while ($mhs_data = $mhs_result->fetch_assoc()) {
  $user_id = $mhs_data['user_id'];
  
  // Cek apakah sudah ada record
  $cek = $conn->prepare("
    SELECT id FROM pengumpulan_tugas 
    WHERE tugas_id = ? AND user_id = ?
  ");
  $cek->bind_param("ii", $tugas_id, $user_id);
  $cek->execute();
  $cek_result = $cek->get_result();
  
  if ($cek_result->num_rows == 0) {
    // Insert baru
    $insert = $conn->prepare("
      INSERT INTO pengumpulan_tugas (tugas_id, user_id, status)
      VALUES (?, ?, 'Belum Dikumpul')
    ");
    $insert->bind_param("ii", $tugas_id, $user_id);
    $insert->execute();
    $count++;
  }
}

echo json_encode([
  "success" => true,
  "message" => "Tugas berhasil di-assign ke $count mahasiswa"
]);

$mhs_query->close();
$conn->close();
?>
