<?php
// backend/products.php
header('Content-Type: application/json');

require 'db.php'; // kết nối DB

$sql = "SELECT id, name, slug, description, img_path, price, cost, stock, categories FROM products";
$result = $conn->query($sql);

$products = [];

if($result && $result->num_rows > 0){
    while($row = $result->fetch_assoc()){
        $products[] = [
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
    }
}

echo json_encode(['products' => $products]);
?>
