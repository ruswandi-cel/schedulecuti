<?php
// db.php - koneksi database

$host     = "localhost";   // server
$user     = "root";        // default user MySQL/XAMPP
$password = "";            // password MySQL (kosong default XAMPP)
$dbname   = "schedulecuti_db";

// buat koneksi
$conn = mysqli_connect($host, $user, $password, $dbname);

// cek koneksi
if (!$conn) {
    die("Koneksi gagal: " . mysqli_connect_error());
}
?>