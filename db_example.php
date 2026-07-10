<?php
$host = 'localhost';
$user = 'root';
$pass = 'YOUR_PASSWORD_HERE';   // ← Replace with your MySQL password
$dbname = 'fire_safety_bot';

$conn = new mysqli($host, $user, $pass, $dbname);
if ($conn->connect_error) {
    die(json_encode(['reply' => 'Database connection failed']));
}
?>