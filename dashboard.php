<?php
session_start();
if (!isset($_SESSION['admin_logged_in'])) {
    header("Location: login.php");
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Admin</title>
</head>
<body>
    <h2>Selamat datang, <?= htmlspecialchars($_SESSION['admin_username']); ?>!</h2>

    <h3>Upload Data Cuti</h3>
    <form action="upload.php" method="post" enctype="multipart/form-data">
        <input type="file" name="file" accept=".xlsx,.xls,.csv" required>
        <button type="submit" name="submit">Upload</button>
    </form>

    <p><a href="logout.php">Logout</a></p>
</body>
</html>