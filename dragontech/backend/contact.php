<?
include 'db.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents('php://input'), true);
$name = $data['name'] ?? '';
$email = $data['email'] ?? '';
$message = $data['message'] ?? '';

if(!$name || !$email || !$message){ echo json_encode(['success'=>false]); exit; }

// save to DB
$mysqli = new mysqli("localhost","root","","dragontech");
if($mysqli->connect_error){ echo json_encode(['success'=>false]); exit; }

$stmt = $mysqli->prepare("INSERT INTO post_comments(id,post_id,user_id,body,is_moderated,created_at) VALUES(?,?,?,?,?,NOW())");
$id = uniqid(); $post_id='0'; $user_id=null; $is_mod=0;
$stmt->bind_param("sssis",$id,$post_id,$user_id,$message,$is_mod); $stmt->execute(); $stmt->close(); $mysqli->close();

echo json_encode(['success'=>true]);
?>
