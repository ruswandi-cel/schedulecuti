<?php
include("../includes/db.php");

// ambil data cuti
$query = "SELECT * FROM schedule_cuti ORDER BY job_title, no ASC";
$result = mysqli_query($conn, $query);
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Schedule Cuti GSE</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; }
        h2 { text-align: center; margin: 20px 0; }
        table { border-collapse: collapse; width: 95%; margin: 0 auto; background: #fff; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: center; font-size: 14px; }
        th { background: #b22222; color: #fff; }
        tr:nth-child(even) { background: #f9f9f9; }
        .job-title { background: #444; color: #fff; font-weight: bold; text-align: left; }
    </style>
</head>
<body>
    <h2>Schedule Cuti GSE T-2D (Group A) Tahun 2025</h2>
    <table>
        <tr>
            <th>NO</th>
            <th>NAMA</th>
            <th>JOB TITLE</th>
            <th>JAN</th>
            <th>FEB</th>
            <th>MAR</th>
            <th>APR</th>
            <th>MEI</th>
            <th>JUN</th>
            <th>JUL</th>
            <th>AGU</th>
            <th>SEP</th>
            <th>OKT</th>
            <th>NOV</th>
            <th>DES</th>
            <th>TOTAL CUTI</th>
            <th>STATUS</th>
        </tr>
        <?php 
        $last_job = "";
        while($row = mysqli_fetch_assoc($result)) {
            // kalau job_title beda, tampilkan header
            if ($last_job != $row['job_title']) {
                echo "<tr><td colspan='17' class='job-title'>".$row['job_title']."</td></tr>";
                $last_job = $row['job_title'];
            }
            echo "<tr>
                <td>{$row['no']}</td>
                <td>{$row['nama']}</td>
                <td>{$row['job_title']}</td>
                <td>{$row['jan']}</td>
                <td>{$row['feb']}</td>
                <td>{$row['mar']}</td>
                <td>{$row['apr']}</td>
                <td>{$row['mei']}</td>
                <td>{$row['jun']}</td>
                <td>{$row['jul']}</td>
                <td>{$row['agu']}</td>
                <td>{$row['sep']}</td>
                <td>{$row['okt']}</td>
                <td>{$row['nov']}</td>
                <td>{$row['des']}</td>
                <td>{$row['total_cuti']}</td>
                <td>{$row['status']}</td>
            </tr>";
        }
        ?>
    </table>
</body>
</html>