<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost","root","","flutter_db");
if (!$conn) {
  echo json_encode(["success"=>false]);
  exit;
}

$user_id = $_GET['user_id'] ?? '';

if ($user_id=='') {
  echo json_encode(["success"=>false]);
  exit;
}

$sql = "
SELECT u.name, u.email, pd.nidn, pd.fakultas
FROM users u
JOIN profil_dosen pd ON pd.user_id = u.id
WHERE u.id = ?
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i",$user_id);
$stmt->execute();
$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
  echo json_encode(["success"=>true,"data"=>$row]);
} else {
  echo json_encode(["success"=>false]);
}
