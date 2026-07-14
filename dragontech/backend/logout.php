<?php
session_start();

// Xóa toàn bộ session
session_unset();
session_destroy();

// Trả JSON (vì login đang dùng API JSON)
header('Content-Type: application/json');
echo json_encode([
    'success' => true,
    'message' => 'Logged out'
]);
exit();
?>
