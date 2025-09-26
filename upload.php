<?php
session_start();
if (!isset($_SESSION['admin_logged_in'])) {
    header("Location: login.php");
    exit;
}

include("../includes/db.php");

require '../vendor/autoload.php'; // pastikan path benar

use PhpOffice\PhpSpreadsheet\IOFactory;

$message = "";

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    if (isset($_FILES['file']['name']) && $_FILES['file']['name'] != "") {
        $fileName = $_FILES['file']['tmp_name'];

        try {
            $spreadsheet = IOFactory::load($fileName);
            $sheetData = $spreadsheet->getActiveSheet()->toArray(null, true, true, true);

            // kosongkan tabel lama dulu
            mysqli_query($conn, "TRUNCATE TABLE schedule_cuti");

            $startRow = 3; // baris mulai isi data (sesuai excel kamu)
            foreach ($sheetData as $rowIndex => $row) {
                if ($rowIndex < $startRow) continue; // skip header

                $no   = $row['A'];
                $nama = $row['B'];
                $job  = $row['C'];
                $jan  = $row['D'];
                $feb  = $row['E'];
                $mar  = $row['F'];
                $apr  = $row['G'];
                $mei  = $row['H'];
                $jun  = $row['I'];
                $jul  = $row['J'];
                $agu  = $row['K'];
                $sep  = $row['L'];
                $okt  = $row['M'];
                $nov  = $row['N'];
                $des  = $row['O'];
                $total= $row['P'];
                $status = $row['Q'];

                if ($nama == "" && $job == "") continue; // skip baris kosong

                $sql = "INSERT INTO schedule_cuti 
                (no, nama, job_title, jan, feb, mar, apr, mei, jun, jul, agu, sep, okt, nov, des, total_cuti, status)
                VALUES 
                ('$no', '$nama', '$job', '$jan', '$feb', '$mar', '$apr', '$mei', '$jun', '$jul', '$agu', '$sep', '$okt', '$nov', '$des', '$total', '$status')";
                
                mysqli_query($conn, $sql);
            }

            $message = "✅ Data berhasil diupload dan disimpan.";
        } catch (Exception $e) {
            $message = "❌ Gagal membaca file: " . $e->getMessage();
        }
    } else {
        $message = "⚠️ Silakan pilih file Excel dulu.";
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Upload Data Cuti</title>
</head>
<body>
    <h2>Upload Data Cuti</h2>
    <?php if ($message != "") echo "<p>$message</p>"; ?>
    <form method="post" enctype="multipart/form-data">
        <input type="file" name="file" accept=".xlsx,.xls">
        <button type="submit">Upload</button>
    </form>
    <p><a href="dashboard.php">⬅️ Kembali ke Dashboard</a></p>
</body>
</html>