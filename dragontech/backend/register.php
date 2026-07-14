<?php
header('Content-Type: application/json');
include 'db.php';

function uuidv4() {
    return sprintf(
        '%04x%04x-%04x-%04x-%04x-%04x%04x%04x',
        mt_rand(0, 0xffff), mt_rand(0, 0xffff),
        mt_rand(0, 0xffff),
        mt_rand(0, 0x0fff) | 0x4000,
        mt_rand(0, 0x3fff) | 0x8000,
        mt_rand(0, 0xffff), mt_rand(0, 0xffff), mt_rand(0, 0xffff)
    );
}

$input = json_decode(file_get_contents('php://input'), true);
$full_name = trim($input['name'] ?? '');
$email = trim($input['email'] ?? '');
$password = $input['password'] ?? '';

if (!$full_name || !$email || !$password) {
    echo json_encode(['success'=>false,'message'=>'Missing required fields']);
    exit;
}

$id = uuidv4();
$hash = password_hash($password, PASSWORD_DEFAULT);

$sql = $conn->prepare("INSERT INTO users (id, full_name, email, password_hash, roles, created_at, updated_at) VALUES (?, ?, ?, ?, 'user', NOW(), NOW())");
$sql->bind_param("ssss", $id, $full_name, $email, $hash);

if ($sql->execute()) {
    echo json_encode([
        'success' => true,
        'user' => [
            'id' => $id,
            'full_name' => $full_name,
            'email' => $email
        ]
    ]);
} else {
    echo json_encode(['success'=>false,'message'=>'DB error: '.$conn->error]);
}
?>
