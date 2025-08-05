<?php
$host = 'localhost';  // Ganti sesuai host Anda
$username = 'cms';   // Ganti sesuai username database Anda
$password = 's0t0kudus';       // Ganti sesuai password database Anda
$dbname = 'cms_project_monitoring'; // Ganti sesuai nama database Anda

// Koneksi ke database
$conn = new mysqli($host, $username, $password, $dbname);

// Cek koneksi
if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}
?>
