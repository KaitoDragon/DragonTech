<?php
session_start();
header('Content-Type: application/json');

if(!isset($_SESSION['cart'])) $_SESSION['cart'] = [];

$input = json_decode(file_get_contents('php://input'), true);
$action = $input['action'] ?? '';
$item = $input['item'] ?? [];

switch($action){
    case 'add':
        $id = $item['id'];
        $found = false;
        foreach($_SESSION['cart'] as &$c){
            if($c['id']==$id){ 
                $c['qty'] += $item['qty']; 
                $found = true; 
                break; 
            }
        }
        if(!$found) $_SESSION['cart'][] = $item;
        echo json_encode(['success'=>true,'cart'=>$_SESSION['cart']]);
        break;

    case 'remove':
        $id = $item['id'];
        $_SESSION['cart'] = array_filter($_SESSION['cart'], fn($c)=>$c['id']!=$id);
        echo json_encode(['success'=>true,'cart'=>$_SESSION['cart']]);
        break;

    case 'change':
        $id = $item['id']; $delta = $item['delta'];
        foreach($_SESSION['cart'] as &$c){
            if($c['id']==$id){ $c['qty'] += $delta; if($c['qty']<1) $c['qty']=1; break; }
        }
        echo json_encode(['success'=>true,'cart'=>$_SESSION['cart']]);
        break;

    case 'clear':
        $_SESSION['cart'] = [];
        echo json_encode(['success'=>true,'cart'=>$_SESSION['cart']]);
        break;

    default:
        echo json_encode(['success'=>true,'cart'=>$_SESSION['cart']]);
}
?>
