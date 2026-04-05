<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../config/db.php';

$conn = getDBConnection();
$sql = "SELECT * FROM destinations ORDER BY created_at DESC";
$result = $conn->query($sql);

$destinations = [];
while ($row = $result->fetch_assoc()) {
    $destinations[] = $row;
}

echo json_encode($destinations);
$conn->close();