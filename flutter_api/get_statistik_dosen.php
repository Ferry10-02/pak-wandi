
<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success" => false, "message" => "DB error"]);
  exit;
}

$dosen_id = $_GET['dosen_id'] ?? '';

if ($dosen_id == '') {
  echo json_encode(["success" => false, "message" => "dosen_id diperlukan"]);
  exit;
}

// Total MK milik dosen
$mk_query = $conn->prepare("SELECT COUNT(*) as total FROM mata_kuliah WHERE dosen_id = ?");
$mk_query->bind_param("i", $dosen_id);
$mk_query->execute();
$mk_result = $mk_query->get_result();
$mk_data = $mk_result->fetch_assoc();
$total_mk = $mk_data['total'] ?? 0;

// Total Mahasiswa (dari KRS yang mengambil MK dosen ini)
$mhs_query = $conn->prepare("
  SELECT COUNT(DISTINCT krs.user_id) as total 
  FROM krs 
  WHERE mk_id IN (SELECT id FROM mata_kuliah WHERE dosen_id = ?)
");
$mhs_query->bind_param("i", $dosen_id);
$mhs_query->execute();
$mhs_result = $mhs_query->get_result();
$mhs_data = $mhs_result->fetch_assoc();
$total_mahasiswa = $mhs_data['total'] ?? 0;

// Tugas Dinilai (tugas yang sudah dikumpulkan)
$dinilai_query = $conn->prepare("
  SELECT COUNT(*) as total 
  FROM pengumpulan_tugas pt
  JOIN tugas t ON pt.tugas_id = t.id
  WHERE t.dosen_id = ? AND pt.status = 'dikumpulkan'
");
$dinilai_query->bind_param("i", $dosen_id);
$dinilai_query->execute();
$dinilai_result = $dinilai_query->get_result();
$dinilai_data = $dinilai_result->fetch_assoc();
$tugas_dinilai = $dinilai_data['total'] ?? 0;

// Tugas Pending (belum dikumpulkan)
$pending_query = $conn->prepare("
  SELECT COUNT(*) as total 
  FROM pengumpulan_tugas pt
  JOIN tugas t ON pt.tugas_id = t.id
  WHERE t.dosen_id = ? AND pt.status != 'dikumpulkan'
");
$pending_query->bind_param("i", $dosen_id);
$pending_query->execute();
$pending_result = $pending_query->get_result();
$pending_data = $pending_result->fetch_assoc();
$tugas_pending = $pending_data['total'] ?? 0;

echo json_encode([
  "success" => true,
  "total_mk" => $total_mk,
  "total_mahasiswa" => $total_mahasiswa,
  "tugas_dinilai" => $tugas_dinilai,
  "tugas_pending" => $tugas_pending
]);

$mk_query->close();
$mhs_query->close();
$dinilai_query->close();
$pending_query->close();
$conn->close();
?>
