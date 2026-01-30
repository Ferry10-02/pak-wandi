<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost","root","","flutter_db");

$id = $_POST['id'] ?? 0;
$nama = $_POST['nama_mk'] ?? '';

if($id == 0 || $nama == ''){
  echo json_encode(["success"=>false,"message"=>"Data tidak lengkap"]);
  exit;
}

mysqli_query(
  $conn,
  "UPDATE mata_kuliah SET nama_mk='$nama' WHERE id='$id'"
);

if(mysqli_affected_rows($conn) > 0){
  echo json_encode(["success"=>true]);
}else{
  echo json_encode(["success"=>false,"message"=>"Data tidak berubah"]);
}
