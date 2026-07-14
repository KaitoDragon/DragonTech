<?php
$host = "";
$user = "";
$pass = "";
$db = "";

if(strpos($_SERVER['HTTP_HOST'], 'localhost') !== false){
    $host = "localhost";
    $user = "root";
    $pass = "";
    $db = "dragontech";
} else {
    $host = "sql103.infinityfree.com";
    $user = "if0_40415463";
    $pass = "7J50cNgfcKkxOix";
    $db = "if0_40415463_dragontech";
}

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) { 
    die("Connection failed: " . $conn->connect_error); 
}
$conn->set_charset("utf8");
?>
