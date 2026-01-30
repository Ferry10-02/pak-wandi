<?php
$conn = mysqli_connect("localhost","root","","flutter_db");

$id = $_POST['id'];
mysqli_query($conn,"DELETE FROM jadwal_kuliah WHERE id='$id'");
echo json_encode(["success"=>true]);
