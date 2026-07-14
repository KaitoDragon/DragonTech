  -- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 21, 2025 at 06:15 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dragontech`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` char(1) NOT NULL,
  `user_id` char(1) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` char(36) NOT NULL,
  `user_id` char(36) DEFAULT NULL,
  `status` enum('draft','pending','paid','processing','shipped','completed','cancelled','refunded') NOT NULL DEFAULT 'draft',
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping_address` longtext DEFAULT NULL,
  `billing_address` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` char(36) NOT NULL,
  `order_id` char(36) NOT NULL,
  `product_id` char(36) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `line_total` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` char(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `img_path` varchar(2083) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cost` decimal(12,2) DEFAULT 0.00,
  `stock` int(11) DEFAULT 0,
  `categories` varchar(360) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `description`, `img_path`, `price`, `cost`, `stock`, `categories`) VALUES
('1', 'Aorus 17X', 'aorus-17x', 'Laptop gaming cao cấp với Core i9 và RTX 4080.', 'aorus-17x.png', 2599.00, 2000.00, 6, 'Laptop'),
('10', 'AORUS 15', 'aorus-15', 'Laptop gaming mỏng nhẹ, RTX 4070, màn 165Hz.', 'aorus-15.png', 1899.00, 1400.00, 9, 'Laptop'),
('11', 'Corsair Scimitar', 'corsair-scimitar', 'Chuột chơi game hiệu năng cao, nhiều nút macro tùy chỉnh', 'Corsair Scimitar.png', 149.99, 120.00, 10, 'Mouse'),
('12', 'Logitech Pro X', 'logitech-pro-x', 'Tai nghe chơi game chuyên nghiệp, âm thanh rõ nét, mic chất lượng cao', 'Logitech Pro X.png', 129.99, 100.00, 15, 'Headphone'),
('13', 'Raven Razer 15', 'raven-razer-15', 'Laptop gaming mạnh mẽ với màn hình 15 inch, đồ họa cao cấp', 'Raven Razer 15.png', 1999.99, 1500.00, 5, 'Laptop'),
('14', 'Rogue Zephyrus', 'rogue-zephyrus', 'Laptop siêu mỏng nhưng hiệu năng cực mạnh, thích hợp chơi game và làm việc', 'Rogue Zephyrus.png', 2499.99, 2000.00, 7, 'Laptop'),
('15', 'Samsung Odyssey G9', 'samsung-odyssey-g9', 'Màn hình cong siêu rộng 49 inch, độ phân giải cao, trải nghiệm chơi game tuyệt vời', 'Samsung Odyssey G9.png', 1499.99, 1200.00, 8, 'Screen'),
('16', 'Razer DeathAdder V2', 'razer-deathadder-v2', 'Chuột gaming chuyên nghiệp, cảm biến chính xác, thiết kế ergonomic', 'Razer DeathAdder V2.png', 79.99, 60.00, 20, 'Mouse'),
('17', 'SteelSeries Apex 7', 'steelseries-apex-7', 'Bàn phím cơ cao cấp, switch quang học, LED RGB', 'SteelSeries Apex 7.png', 159.99, 120.00, 15, 'Keyboard'),
('18', 'HyperX Cloud II', 'hyperx-cloud-ii', 'Tai nghe gaming 7.1, âm thanh sống động, mic rời tiện lợi', 'HyperX Cloud II.png', 99.99, 80.00, 25, 'Headphone'),
('19', 'Corsair K70 RGB', 'corsair-k70-rgb', 'Bàn phím cơ chơi game, switch Cherry MX, LED RGB', 'Corsair K70 RGB.png', 149.99, 120.00, 10, 'Keyboard'),
('2', 'ASUS ROG Strix G16', 'rog-strix-g16', 'Màn 16 inch 240Hz, RTX 4070, tản nhiệt vượt trội.', 'rog-g16.png', 1999.00, 1500.00, 12, 'Laptop'),
('20', 'Logitech G502 Hero', 'logitech-g502-hero', 'Chuột gaming chuyên nghiệp, 11 nút lập trình, DPI cao', 'Logitech G502 Hero.png', 69.99, 55.00, 30, 'Mouse'),
('21', 'Roccat Vulcan 121 AIMO', 'roccat-vulcan-121', 'Bàn phím cơ chơi game, LED RGB, switch Titan', 'Roccat Vulcan 121 AIMO.png', 129.99, 100.00, 12, 'Keyboard'),
('22', 'Elgato Stream Deck', 'elgato-stream-deck', 'Bảng điều khiển cho stream, 15 phím LCD tùy chỉnh', 'Elgato Stream Deck.png', 149.99, 120.00, 8, 'Deck'),
('23', 'Razer BlackWidow V3', 'razer-blackwidow-v3', 'Bàn phím cơ cao cấp, switch Razer, LED RGB', 'Razer BlackWidow V3.png', 139.99, 110.00, 14, 'Keyboard'),
('24', 'Logitech Pro X 2 Wireless', 'logitech-g-pro-x', 'Tai nghe gaming chuyên nghiệp, mic rời, âm thanh rõ nét', 'Logitech Pro X 2 Wireless.png', 129.99, 100.00, 18, 'Headphone'),
('25', 'Corsair MM800 RGB', 'corsair-mm800-rgb', 'Lót chuột gaming với LED RGB, bề mặt siêu mịn, tản nhiệt', 'Corsair MM800 RGB.png', 79.99, 60.00, 20, 'Pad'),
('3', 'MSI Raider GE78', 'msi-ge78', 'Laptop hiệu năng cao dành cho game + đồ họa, LED bar đẹp.', 'msi-ge78.png', 2599.00, 2000.00, 0, 'Laptop'),
('4', 'Acer Predator Helios 300', 'predator-helios-300', 'Laptop gaming tầm trung, hiệu năng ổn, RTX 3060.', 'helios-300.png', 1499.00, 1100.00, 10, 'Laptop'),
('5', 'Lenovo Legion 5 Pro', 'legion-5-pro', 'Máy chơi game 2K mạnh mẽ, màn hình đẹp, build chắc.', 'legion-5-pro.png', 1899.00, 1400.00, 8, 'Laptop'),
('6', 'Razer Blade 16', 'razer-blade-16', 'Thiết kế mỏng nhẹ, RTX 4080, build full kim loại.', 'razer-blade-16.png', 3299.00, 2700.00, 4, 'Laptop'),
('7', 'Dell Alienware M18', 'alienware-m18', 'Màn 18 inch khổng lồ, RTX 4090, chơi game tối ưu.', 'alienware-m18.png', 3799.00, 3100.00, 3, 'Laptop'),
('8', 'HP Omen 17', 'hp-omen-17', 'Laptop gaming mạnh, tỏa nhiệt tốt, RTX 4070.', 'omen-17.png', 1999.00, 1500.00, 11, 'Laptop'),
('9', 'Gigabyte G5 KF', 'gigabyte-g5-kf', 'Laptop gaming giá rẻ nhưng mạnh, RTX 4060.', 'gigabyte-g5.png', 1099.00, 900.00, 15, 'Laptop');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` char(36) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `roles` varchar(150) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password_hash`, `full_name`, `roles`, `created_at`, `updated_at`) VALUES
('', 'Dragon@gmail.com', '$2y$10$oDtEViJ8PQLhlHdMGn7rPe6lFJkAPpq.8JubFnk/JxxhG26hdvz8i', 'Dragon', 'admin', '2025-11-21 02:00:04', '2025-11-21 02:00:37'),
('170a9267-79a6-4028-948c-3697ef8ca621', 'Lonk@gmail.com', '$2y$10$cZi9C6ApONPXsGtNOEA9xeL2SSs2dRfbU/rQ.cWLnhfznpT8BbWQK', 'Shireiko', 'user', '2025-11-21 12:13:08', '2025-11-21 12:13:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_user` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `fk_order_items_product` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
