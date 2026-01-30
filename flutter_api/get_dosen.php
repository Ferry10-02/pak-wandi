
<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost", "root", "", "flutter_db");
if (!$conn) {
  echo json_encode(["success" => false, "message" => "DB error"]);
  exit;
}

// Ambil semua dosen dari tabel users dengan role = 'dosen'
$query = $conn->prepare("
  SELECT id, name, email, role 
  FROM users 
  WHERE role = 'dosen'
  ORDER BY name ASC
");

$query->execute();
$result = $query->get_result();

$dosen = [];
while ($row = $result->fetch_assoc()) {
  $dosen[] = [
    'id' => $row['id'],
    'name' => $row['name'],
    'email' => $row['email'],
    'mata_kuliah' => 'Belum ditentukan',
    'telepon' => '-',
    'ruangan' => '-'
  ];
}

echo json_encode([
  "success" => true,
  "data" => $dosen
]);

$query->close();
$conn->close();
?>
