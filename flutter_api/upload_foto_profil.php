<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

$conn = mysqli_connect("localhost","root","","flutter_db");

$user_id = $_POST['user_id'];

if (!isset($_FILES['photo'])) {
  echo json_encode(["success"=>false]);
  exit;
}

$dir = "uploads/";
if (!is_dir($dir)) mkdir($dir);

$file = time().'_'.$_FILES['photo']['name'];
$path = $dir.$file;

move_uploaded_file($_FILES['photo']['tmp_name'], $path);

mysqli_query($conn,"
  UPDATE users SET photo='$path'
  WHERE id='$user_id'
");

echo json_encode([
  "success"=>true,
  "photo"=>$path
]);
