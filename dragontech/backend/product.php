<?php
// backend/product.php
header('Content-Type: application/json');

require 'db.php'; // kết nối DB

if(!isset($_GET['id'])){
    echo json_encode(['success'=>false,'message'=>'No product ID']); 
    exit;
}

$id = intval($_GET['id']);

$sql = "SELECT id, name, slug, description, img_path, price, cost, stock, categories FROM products WHERE id = $id LIMIT 1";
$result = $conn->query($sql);

if($result && $result->num_rows > 0){
    $row = $result->fetch_assoc();
    $product = [
        'id' => $row['id'],
        'name' => $row['name'],
        'slug' => $row['slug'],
        'desc' => $row['description'],
        'img' => $row['img_path'],
        'price' => floatval($row['price']),
        'cost' => floatval($row['cost']),
        'stock' => intval($row['stock']),
        "category" => $row["categories"]
    ];
    echo json_encode(['success'=>true,'product'=>$product]);
}else{
    echo json_encode(['success'=>false,'message'=>'Product not found']);
}
?>
