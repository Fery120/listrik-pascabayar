<!DOCTYPE html>
<html>

<head>
	<title></title>
	<link rel="stylesheet" type="text/css" href="../css/bootstrap.css">
</head>

<body>

</body>

</html>
<?php
session_start();
include "net.php";

$username  = $_POST['username'];
$password  = $_POST['password'];
$pwd       = md5($password);

$sesi = $conn->query("SELECT * FROM `admin` WHERE `username`='$username' AND `password`='$pwd'");
$confirm = $sesi->num_rows;

if ($confirm == 1) {
    $isi = $sesi->fetch_assoc();
    $data = array(
        'nama'    => $isi['nama'],
        'id'      => $isi['id'],
        'nopeg'   => $isi['noPegawai'],
        'status'  => "Administrator"
    );
    $_SESSION['admin'] = $data;
    echo "<meta http-equiv='refresh' content='1;url=../admin'>";
} else {
    echo "<script>alert('Username Dan Password Salah!');location='../admin/login.php'</script>";
}
?>