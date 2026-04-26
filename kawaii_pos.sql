-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 26, 2026 at 05:32 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kawaii_pos`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `process_sale` (IN `p_product_id` INT, IN `p_qty` INT)   BEGIN
    DECLARE current_stock INT;

    SELECT stock INTO current_stock 
    FROM inventory 
    WHERE product_id = p_product_id;

    IF current_stock >= p_qty THEN
        UPDATE inventory
        SET stock = stock - p_qty
        WHERE product_id = p_product_id;
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `restock_product` (IN `pid` INT, IN `qty` INT)   BEGIN
    UPDATE inventory
    SET stock = stock + qty
    WHERE product_id = pid;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `action`, `created_at`) VALUES
(1, 'New sale created ID: 1001  - Total: ₱350.00', '2026-04-01 02:30:08'),
(2, 'Sale completed ID: 1002 - Total: ₱240.00', '2026-04-01 01:40:20'),
(3, 'New sale created ID: 1003 - Total: ₱180.00', '2026-03-31 22:00:42'),
(4, 'Sale completed ID: 1004 - Total: ₱900.00', '2026-04-02 04:28:03'),
(5, 'New sale created ID: 1005 - Total: ₱90.00', '2026-04-01 20:13:00'),
(6, 'Sale completed ID: 1006 - Total: ₱500.00', '2026-04-03 12:23:16'),
(7, 'Sale completed ID: 1007 - Total: ₱1600.00', '2026-04-03 02:45:37'),
(8, 'Sale completed ID: 1008 - Total: ₱450.00', '2026-04-04 01:20:01'),
(9, 'New sale created ID: 1009 - Total: ₱280.00', '2026-04-03 18:40:20'),
(10, 'Sale completed ID: 1010 - Total: ₱1000.00', '2026-04-04 21:00:47'),
(11, 'New sale created ID: 1011 - Total: ₱350.00', '2026-04-04 23:30:24'),
(12, 'Sale completed ID: 1012 - Total: ₱1200.00', '0000-00-00 00:00:00'),
(13, 'New sale created ID: 1013 - Total: ₱1350.00', '2026-04-05 19:48:59'),
(14, 'Sale completed ID: 1014 - Total: ₱800.00', '2026-04-05 17:09:45'),
(15, 'New sale created ID: 1015 - Total: ₱650.00', '2026-04-05 21:25:20'),
(16, 'Sale completed ID: 1016 - Total: ₱120.00', '2026-04-07 01:40:10'),
(17, 'New sale created ID: 1017 - Total: ₱450.00', '2026-04-06 23:15:00'),
(18, 'Sale completed ID: 1018 - Total: ₱400.00', '2026-04-07 00:10:01'),
(19, 'New sale created ID: 1019 - Total: ₱350.00', '2026-04-06 20:00:56'),
(20, 'Sale completed ID: 1020 - Total: ₱600.00', '2026-04-27 01:20:40');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(5, 'Accessories'),
(2, 'Chiikawa Products'),
(4, 'Fashion'),
(3, 'Pokemon Products'),
(1, 'Sanrio Goodies');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `contact`) VALUES
(1, 'Anna Cruz', '09123456789'),
(2, 'Mika Tan', '09987654321'),
(3, 'Mikha Lim', '09234567891'),
(4, 'Aiah Arceta', '09345678912'),
(5, 'Maloi', '09456789123'),
(6, 'Colet', '09567891234'),
(7, 'Sheena', '09678912345'),
(8, 'Gwen', '09789123456'),
(9, 'Stacy', '09891234567'),
(10, 'Jhoanna Robles', '09912345678');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `stock` int(11) NOT NULL CHECK (`stock` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`id`, `product_id`, `stock`) VALUES
(1, 1, 17),
(2, 2, 27),
(3, 3, 15),
(4, 4, 20),
(5, 5, 37),
(6, 6, 18),
(7, 7, 22),
(8, 8, 35),
(9, 9, 14),
(10, 10, 10),
(11, 11, 15),
(12, 12, 5),
(13, 13, 8),
(14, 14, 3),
(15, 15, 15),
(16, 16, 20),
(17, 17, 5),
(18, 18, 20),
(19, 19, 15),
(20, 20, 12);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `method` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `sale_id`, `amount`, `method`) VALUES
(1, 1001, 350.00, 'cash'),
(2, 1002, 240.00, 'e-wallet'),
(3, 1003, 180.00, 'cash'),
(4, 1004, 900.00, 'e-wallet'),
(5, 1005, 90.00, 'cash'),
(6, 1006, 500.00, 'e-wallet'),
(7, 1007, 1600.00, 'card'),
(8, 1008, 450.00, 'cash'),
(9, 1009, 280.00, 'e-wallet'),
(10, 1010, 1000.00, 'card'),
(11, 1011, 350.00, 'cash'),
(12, 1012, 1200.00, 'card'),
(13, 1013, 1350.00, 'card'),
(14, 1014, 800.00, 'card'),
(15, 1015, 650.00, 'e-wallet'),
(16, 1016, 120.00, 'cash'),
(17, 1017, 450.00, 'cash'),
(18, 1018, 400.00, 'e-wallet'),
(19, 1019, 350.00, 'cash'),
(20, 1020, 600.00, 'e-wallet');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `image`, `category_id`, `price`) VALUES
(1, 'Hello Kitty Plush', 'https://i.imgur.com/8zfDCUw.jpeg', 1, 350.00),
(2, 'My Melody Keychain', 'https://i.imgur.com/3KFUjfR.jpeg', 1, 120.00),
(3, 'Kuromi Notebook', 'https://i.imgur.com/E4azKFn.jpeg', 1, 180.00),
(4, 'Chiikawa Plush Toy', 'https://i.imgur.com/UqFRqsW.jpeg', 2, 300.00),
(5, 'Hachiware Sticker Pack', 'https://i.imgur.com/Hlbuiub.jpeg', 2, 90.00),
(6, 'Usagi Mini Figure', 'https://i.imgur.com/6Oud7V0.jpeg', 2, 250.00),
(7, 'Pikachu Plush', 'https://i.imgur.com/OtKuV4S.jpeg', 3, 400.00),
(8, 'Pokeball Keychain', 'https://i.imgur.com/jRAF7He.jpeg', 3, 150.00),
(9, 'Charmander Figure', 'https://i.imgur.com/VvkT8g6.jpeg', 3, 280.00),
(10, 'Cinnamoroll Plushie', 'cinnamoroll plushie.jpg', 1, 500.00),
(11, 'Cute Fluffy Kawaii Shark Hooded Onesie with Tail', '69ecd526768d2.jpg', 4, 1500.00),
(12, 'Kitty Beanie Korean Style Woolly Knitted Hat', '69ed7b99e43d8.jpg', 4, 700.00),
(13, 'Lucky Cat Charm Jewelry', '69ed7cd9de16f.jpg', 5, 110.00),
(14, 'Seashells clip', '69ed7e09138b8.jpg', 5, 250.00),
(15, 'Bunny Plush Cotton Slippers', '69ed806c2e6bf.jpg', 4, 550.00),
(16, 'Vintage Cat Eye Sunglasses', '69ed812192818.jpg', 4, 120.00),
(17, 'Kawaii Cat Ita Bag – Transparent Pocket Backpack', '69ed81d4855b8.jpg', 4, 900.00),
(18, '1PC Large Rainbow Scrunchie Hairband', '69ed832088c76.jpg', 5, 200.00),
(19, '3 pcs Cat Bread Phone Charm Set', '69ed834f38523.jpg', 5, 400.00),
(20, 'Sakura Fan Cat Earrings', '69ed838804138.jpg', 5, 500.00);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `customer_id`, `total`, `created_at`) VALUES
(1001, 1, 350.00, '2026-04-01 02:30:08'),
(1002, 2, 240.00, '2026-04-01 01:40:20'),
(1003, 3, 180.00, '2026-03-31 22:00:42'),
(1004, 4, 900.00, '2026-04-02 04:28:03'),
(1005, 5, 90.00, '2026-04-01 20:13:00'),
(1006, 6, 500.00, '2026-04-02 17:05:00'),
(1007, 7, 1600.00, '2026-04-03 02:45:37'),
(1008, 8, 450.00, '2026-04-04 01:20:01'),
(1009, 9, 280.00, '2024-04-03 18:40:20'),
(1010, 10, 1000.00, '2026-04-04 21:00:47'),
(1011, 6, 350.00, '2026-04-04 23:30:24'),
(1012, 3, 1200.00, '2026-04-06 03:37:04'),
(1013, 7, 1350.00, '2026-04-05 19:48:59'),
(1014, 9, 800.00, '2026-04-05 17:09:45'),
(1015, 4, 650.00, '2026-04-05 21:25:20'),
(1016, 1, 120.00, '2026-04-07 01:40:10'),
(1017, 10, 450.00, '2026-04-06 23:15:00'),
(1018, 5, 400.00, '2026-04-07 00:10:01'),
(1019, 2, 350.00, '2026-04-06 20:00:56'),
(1020, 8, 600.00, '2026-04-07 01:20:40');

--
-- Triggers `sales`
--
DELIMITER $$
CREATE TRIGGER `after_sale_insert` AFTER INSERT ON `sales` FOR EACH ROW BEGIN
    INSERT INTO audit_logs (action)
    VALUES (CONCAT('New sale created ID: ', NEW.id));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `sales_details`
--

CREATE TABLE `sales_details` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales_details`
--

INSERT INTO `sales_details` (`id`, `sale_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1001, 6, 1, 350.00),
(2, 1002, 2, 2, 120.00),
(3, 1003, 3, 1, 180.00),
(4, 1004, 4, 3, 300.00),
(5, 1005, 5, 1, 90.00),
(6, 1006, 1, 2, 250.00),
(7, 1007, 2, 4, 400.00),
(8, 1008, 5, 3, 150.00),
(9, 1009, 3, 1, 280.00),
(10, 1010, 4, 2, 500.00),
(11, 1011, 8, 1, 350.00),
(12, 1012, 7, 4, 300.00),
(13, 1013, 6, 3, 450.00),
(14, 1014, 9, 2, 400.00),
(15, 1015, 1, 1, 350.00),
(16, 1016, 2, 1, 120.00),
(17, 1017, 5, 1, 450.00),
(18, 1018, 5, 1, 300.00),
(19, 1019, 6, 1, 250.00),
(20, 1020, 4, 2, 300.00);

--
-- Triggers `sales_details`
--
DELIMITER $$
CREATE TRIGGER `after_sales_detail_insert` AFTER INSERT ON `sales_details` FOR EACH ROW BEGIN
    -- Auto-deduct inventory
    UPDATE inventory
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;

    -- Log the stock movement
    INSERT INTO stock_logs (product_id, change_qty, action)
    VALUES (NEW.product_id, -NEW.quantity, 'SALE');
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `stock_logs`
--

CREATE TABLE `stock_logs` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `change_qty` int(11) DEFAULT NULL,
  `action` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_logs`
--

INSERT INTO `stock_logs` (`id`, `product_id`, `change_qty`, `action`, `created_at`) VALUES
(1, 6, -1, 'SALE', '2026-04-01 02:30:08'),
(2, 2, -2, 'SALE', '2026-04-01 01:40:20'),
(3, 3, -1, 'SALE', '2026-03-31 22:00:42'),
(4, 4, -3, 'SALE', '2026-04-02 04:28:03'),
(5, 5, -1, 'SALE', '2026-04-01 20:13:00'),
(6, 1, -2, 'SALE', '2026-04-02 17:05:00'),
(7, 2, -4, 'SALE', '2026-04-03 02:45:37'),
(8, 5, -3, 'SALE', '2026-04-04 01:20:01'),
(9, 3, -1, 'SALE', '2026-04-03 18:40:20'),
(10, 4, -2, 'SALE', '2026-04-04 21:00:47'),
(11, 8, -1, 'SALE', '2026-04-04 23:30:24'),
(12, 7, -4, 'SALE', '2026-04-05 03:37:04'),
(13, 6, -3, 'SALE', '2026-04-05 19:48:59'),
(14, 9, -2, 'SALE', '2026-04-05 17:09:45'),
(15, 1, -1, 'SALE', '2026-04-05 21:25:20'),
(16, 2, -1, 'SALE', '2026-04-07 01:40:10'),
(17, 5, -1, 'SALE', '2026-04-06 23:15:00'),
(18, 5, -1, 'SALE', '2026-04-07 00:10:01'),
(19, 6, -1, 'SALE', '2026-04-06 20:00:56'),
(20, 4, -2, 'SALE', '2026-04-07 01:20:40');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','cashier','manager') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'admin'),
(2, 'cashier', 'cash123', 'cashier');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `idx_inventory_product` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `idx_payments_sale` (`sale_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `idx_product_name` (`name`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `idx_sales_date` (`created_at`);

--
-- Indexes for table `sales_details`
--
ALTER TABLE `sales_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `idx_sales_details_product` (`product_id`),
  ADD KEY `idx_sales_details_sale` (`sale_id`);

--
-- Indexes for table `stock_logs`
--
ALTER TABLE `stock_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_stock_logs_product` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1037;

--
-- AUTO_INCREMENT for table `sales_details`
--
ALTER TABLE `sales_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `stock_logs`
--
ALTER TABLE `stock_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sales_details`
--
ALTER TABLE `sales_details`
  ADD CONSTRAINT `sales_details_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- ============================================================
-- INVENTORY FOR PRODUCT 20
-- ============================================================
-- Run this once in phpMyAdmin if product 20 has no inventory:
-- INSERT INTO inventory (product_id, stock) VALUES (20, 12);

-- ============================================================
-- TCL - TRANSACTION CONTROL LANGUAGE DEMONSTRATION
-- ============================================================
-- Demonstrates a safe sale transaction with ROLLBACK capability
--
-- START TRANSACTION;
--
-- INSERT INTO sales (customer_id, total, created_at)
-- VALUES (1, 350.00, NOW());
-- SET @sale_id = LAST_INSERT_ID();
--
-- INSERT INTO sales_details (sale_id, product_id, quantity, price)
-- VALUES (@sale_id, 1, 1, 350.00);
--
-- INSERT INTO payments (sale_id, amount, method)
-- VALUES (@sale_id, 350.00, 'cash');
--
-- COMMIT;
-- -- Use ROLLBACK instead of COMMIT to undo on error

-- ============================================================
-- DCL - DATA CONTROL LANGUAGE
-- ============================================================
-- Creates role-based database users with limited privileges
--
-- CREATE USER 'kawaii_cashier'@'localhost' IDENTIFIED BY 'cashier2026';
-- GRANT SELECT, INSERT ON kawaii_pos.sales TO 'kawaii_cashier'@'localhost';
-- GRANT SELECT, INSERT ON kawaii_pos.sales_details TO 'kawaii_cashier'@'localhost';
-- GRANT SELECT, INSERT ON kawaii_pos.payments TO 'kawaii_cashier'@'localhost';
-- GRANT SELECT ON kawaii_pos.products TO 'kawaii_cashier'@'localhost';
-- GRANT SELECT ON kawaii_pos.inventory TO 'kawaii_cashier'@'localhost';
-- GRANT SELECT ON kawaii_pos.customers TO 'kawaii_cashier'@'localhost';
--
-- CREATE USER 'kawaii_manager'@'localhost' IDENTIFIED BY 'manager2026';
-- GRANT SELECT, INSERT, UPDATE ON kawaii_pos.* TO 'kawaii_manager'@'localhost';
--
-- CREATE USER 'kawaii_admin'@'localhost' IDENTIFIED BY 'admin2026';
-- GRANT ALL PRIVILEGES ON kawaii_pos.* TO 'kawaii_admin'@'localhost';
--
-- FLUSH PRIVILEGES;

-- ============================================================
-- JOIN & AGGREGATE QUERIES FOR REPORTING
-- ============================================================

-- INNER JOIN: Sales with customer info
-- SELECT s.id, c.name, s.total, s.created_at
-- FROM sales s INNER JOIN customers c ON s.customer_id = c.id;

-- LEFT JOIN: All customers including those with no purchases
-- SELECT c.name, COUNT(s.id) AS orders, COALESCE(SUM(s.total),0) AS spent
-- FROM customers c LEFT JOIN sales s ON c.id = s.customer_id
-- GROUP BY c.id;

-- Best Selling Products
-- SELECT p.name, SUM(sd.quantity) AS total_sold
-- FROM sales_details sd
-- INNER JOIN products p ON sd.product_id = p.id
-- GROUP BY p.id ORDER BY total_sold DESC;

-- Daily Sales Report
-- SELECT DATE(created_at) AS date, COUNT(*) AS transactions, SUM(total) AS revenue
-- FROM sales GROUP BY DATE(created_at) ORDER BY date DESC;

-- Revenue by Category
-- SELECT cat.name, SUM(sd.quantity * sd.price) AS revenue
-- FROM sales_details sd
-- INNER JOIN products p ON sd.product_id = p.id
-- INNER JOIN categories cat ON p.category_id = cat.id
-- GROUP BY cat.id ORDER BY revenue DESC;