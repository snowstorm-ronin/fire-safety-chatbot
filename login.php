<?php
error_reporting(E_ALL);
ini_set('display_errors', 0);

require 'db.php';

$name = trim($_POST['name'] ?? '');
$phone = trim($_POST['phone'] ?? '');

if ($name === '' || $phone === '') {
    echo json_encode(['status' => 'error', 'message' => 'Missing fields']);
    exit;
}

// Create login_history table if it doesn't exist
$conn->query("CREATE TABLE IF NOT EXISTS login_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(20),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB");

// Insert login record
$stmt = $conn->prepare("INSERT INTO login_history (name, phone) VALUES (?, ?)");
$stmt->bind_param("ss", $name, $phone);
$stmt->execute();
$stmt->close();

echo json_encode(['status' => 'success']);