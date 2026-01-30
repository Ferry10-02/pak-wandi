
<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success" => false, "message" => "DB error"]);
  exit;
}

$user_id = $_GET['user_id'] ?? '';

if ($user_id == '') {
  echo json_encode(["success" => false, "message" => "user_id diperlukan"]);
  exit;
}

// Total tugas dari MK yang diambil mahasiswa
$total_query = $conn->prepare("
  SELECT COUNT(DISTINCT t.id) as total
  FROM tugas t
  JOIN mata_kuliah mk ON t.mk_id = mk.id
  WHERE mk.id IN (SELECT mk_id FROM krs WHERE user_id = ?)
");
$total_query->bind_param("i", $user_id);
$total_query->execute();
$total_result = $total_query->get_result();
$total_data = $total_result->fetch_assoc();
$total_tugas = $total_data['total'] ?? 0;

// Tugas selesai (sudah dikumpulkan)
$selesai_query = $conn->prepare("
  SELECT COUNT(DISTINCT t.id) as total
  FROM tugas t
  JOIN mata_kuliah mk ON t.mk_id = mk.id
  JOIN pengumpulan_tugas pt ON t.id = pt.tugas_id
  WHERE mk.id IN (SELECT mk_id FROM krs WHERE user_id = ?)
  AND pt.user_id = ? AND pt.status = 'Sudah Dikumpul'
");
$selesai_query->bind_param("ii", $user_id, $user_id);
$selesai_query->execute();
$selesai_result = $selesai_query->get_result();
$selesai_data = $selesai_result->fetch_assoc();
$tugas_selesai = $selesai_data['total'] ?? 0;

// Tugas belum selesai
$belum_query = $conn->prepare("
  SELECT COUNT(DISTINCT t.id) as total
  FROM tugas t
  JOIN mata_kuliah mk ON t.mk_id = mk.id
  WHERE mk.id IN (SELECT mk_id FROM krs WHERE user_id = ?)
  AND t.id NOT IN (
    SELECT tugas_id FROM pengumpulan_tugas 
    WHERE user_id = ? AND status = 'Sudah Dikumpul'
  )
");
$belum_query->bind_param("ii", $user_id, $user_id);
$belum_query->execute();
$belum_result = $belum_query->get_result();
$belum_data = $belum_result->fetch_assoc();
$tugas_belum = $belum_data['total'] ?? 0;

echo json_encode([
  "success" => true,
  "total_tugas" => $total_tugas,
  "tugas_selesai" => $tugas_selesai,
  "tugas_belum" => $tugas_belum
]);

$total_query->close();
$selesai_query->close();
$belum_query->close();
$conn->close();
?>
