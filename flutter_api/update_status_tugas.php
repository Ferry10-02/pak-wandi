<?php
include 'koneksi.php';

$id = $_POST['id'];
$status = $_POST['status'];

mysqli_query($conn, "UPDATE tugas SET status='$status' WHERE id='$id'");

echo json_encode(['success' => true]);
