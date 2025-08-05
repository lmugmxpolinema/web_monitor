<?php 
include('db.php');

if (isset($_GET['id'])) {
    $id = $_GET['id'];
    $sql = "DELETE FROM projects WHERE id = $id";
    if ($conn->query($sql) === TRUE) {
        echo "<script>alert('Project berhasil dihapus'); window.location.href = 'index.php';</script>";
    } else {
        echo "<script>alert('Gagal menghapus project');</script>";
    }
}
?>
