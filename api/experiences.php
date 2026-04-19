<?php
header('Content-Type: application/json');
require_once __DIR__ . '/../config/db.php';

$conn = getDBConnection();
$sql = "SELECT e.*, t.name as traveller_name 
        FROM experiences e 
        LEFT JOIN travellers t ON e.traveller_id = t.id 
        ORDER BY e.created_at DESC";
$result = $conn->query($sql);

$experiences = [];

while ($row = $result->fetch_assoc()) {
    $experiences[] = $row;
}

echo json_encode($experiences);
$conn->close();