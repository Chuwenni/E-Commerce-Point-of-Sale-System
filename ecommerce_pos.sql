-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 06:55 AM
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
-- Database: `ecommerce_pos`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`user_id`, `full_name`, `email`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Angela Mae Santos', 'angela.santos@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(2, 'Joshua Miguel Reyes', 'joshua.reyes@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(3, 'Sofia Claire Mendoza', 'sofia.mendoza@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(4, 'Daniel Cruz', 'daniel.cruz@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(5, 'Isabella Garcia', 'isabella.garcia@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(6, 'Nathaniel Flores', 'nathaniel.flores@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(7, 'Camille Rivera', 'camille.rivera@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(8, 'Gabriel Bautista', 'gabriel.bautista@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(9, 'Mikaela Torres', 'mikaela.torres@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(10, 'Paolo Villanueva', 'paolo.villanueva@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller', '2026-12-07 05:28:01'),
(11, 'seller', 'seller', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'seller', '2026-12-07 05:28:45'),
(12, 'bajul', 'bajul@gmail.com', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 'customer', '2026-12-07 05:29:28');

-- --------------------------------------------------------

--
-- Table structure for table `checkouts`
--

CREATE TABLE `checkouts` (
  `checkout_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `checkout_number` varchar(40) NOT NULL,
  `checkout_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `checkout_items`
--

CREATE TABLE `checkout_items` (
  `checkout_item_id` int(10) UNSIGNED NOT NULL,
  `checkout_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(10) UNSIGNED NOT NULL,
  `checkout_id` int(10) UNSIGNED NOT NULL,
  `payment_method` varchar(30) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) NOT NULL DEFAULT 'pending',
  `transaction_reference` varchar(120) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `shop_id` int(10) UNSIGNED DEFAULT NULL,
  `sku` varchar(64) NOT NULL,
  `product_name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stock_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shops`
--

CREATE TABLE `shops` (
  `shop_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `shop_name` varchar(160) NOT NULL,
  `shop_description` text DEFAULT NULL,
  `shop_address` varchar(255) DEFAULT NULL,
  `contact_number` varchar(30) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shops`
--

INSERT INTO `shops` (`shop_id`, `user_id`, `shop_name`, `shop_description`, `shop_address`, `contact_number`, `status`, `created_at`) VALUES
(1, 1, 'Angelas Fashion Hub', 'Affordable everyday clothing, tops, and fashion accessories.', 'Unit 1, Sample Commercial Center, Imus, Cavite', '0917-000-1001', 'active', '2026-12-07 05:28:02'),
(2, 2, 'TechCorner PH', 'Computer accessories, keyboards, mice, cables, and gadgets.', 'Unit 2, Sample Commercial Center, Imus, Cavite', '0917-000-1002', 'active', '2026-12-07 05:28:02'),
(3, 3, 'Sofia Beauty Finds', 'Beauty essentials, skincare, and personal care products.', 'Unit 3, Sample Commercial Center, Dasmarinas, Cavite', '0917-000-1003', 'active', '2026-12-07 05:28:02'),
(4, 4, 'Daily Home Supplies', 'Useful home, kitchen, and cleaning essentials.', 'Unit 4, Sample Commercial Center, Bacoor, Cavite', '0917-000-1004', 'active', '2026-12-07 05:28:02'),
(5, 5, 'Bella Bags and More', 'Bags, wallets, pouches, and travel accessories.', 'Unit 5, Sample Commercial Center, General Trias, Cavite', '0917-000-1005', 'active', '2026-12-07 05:28:02'),
(6, 6, 'ActiveLife Sports', 'Sportswear, fitness accessories, and outdoor essentials.', 'Unit 6, Sample Commercial Center, Imus, Cavite', '0917-000-1006', 'active', '2026-12-07 05:28:02'),
(7, 7, 'Camilles Kitchen', 'Kitchen tools, dining items, and cooking accessories.', 'Unit 7, Sample Commercial Center, Tagaytay, Cavite', '0917-000-1007', 'active', '2026-12-07 05:28:02'),
(8, 8, 'GameZone Supplies', 'Gaming accessories, controllers, headsets, and collectibles.', 'Unit 8, Sample Commercial Center, Silang, Cavite', '0917-000-1008', 'active', '2026-12-07 05:28:02'),
(9, 9, 'GreenLeaf Living', 'Reusable items, organizers, and eco-friendly daily products.', 'Unit 9, Sample Commercial Center, Dasmarinas, Cavite', '0917-000-1009', 'active', '2026-12-07 05:28:02'),
(10, 10, 'PetBuddy Store', 'Pet food, toys, grooming tools, and everyday pet supplies.', 'Unit 10, Sample Commercial Center, Bacoor, Cavite', '0917-000-1010', 'active', '2026-12-07 05:28:02');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_accounts_email` (`email`);

--
-- Indexes for table `checkouts`
--
ALTER TABLE `checkouts`
  ADD PRIMARY KEY (`checkout_id`),
  ADD UNIQUE KEY `uq_checkouts_number` (`checkout_number`),
  ADD KEY `idx_checkouts_user_date` (`user_id`,`checkout_date`);

--
-- Indexes for table `checkout_items`
--
ALTER TABLE `checkout_items`
  ADD PRIMARY KEY (`checkout_item_id`),
  ADD KEY `idx_items_checkout` (`checkout_id`),
  ADD KEY `idx_items_product` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `uq_payments_reference` (`transaction_reference`),
  ADD KEY `idx_payments_checkout` (`checkout_id`),
  ADD KEY `idx_payments_status` (`payment_status`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `uq_products_sku` (`sku`),
  ADD KEY `idx_products_shop` (`shop_id`);

--
-- Indexes for table `shops`
--
ALTER TABLE `shops`
  ADD PRIMARY KEY (`shop_id`),
  ADD UNIQUE KEY `uq_shops_user` (`user_id`),
  ADD UNIQUE KEY `uq_shops_name` (`shop_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `checkouts`
--
ALTER TABLE `checkouts`
  MODIFY `checkout_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `checkout_items`
--
ALTER TABLE `checkout_items`
  MODIFY `checkout_item_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shops`
--
ALTER TABLE `shops`
  MODIFY `shop_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `checkouts`
--
ALTER TABLE `checkouts`
  ADD CONSTRAINT `fk_checkouts_account` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `checkout_items`
--
ALTER TABLE `checkout_items`
  ADD CONSTRAINT `fk_items_checkout` FOREIGN KEY (`checkout_id`) REFERENCES `checkouts` (`checkout_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_checkout` FOREIGN KEY (`checkout_id`) REFERENCES `checkouts` (`checkout_id`) ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_shop` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`shop_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `shops`
--
ALTER TABLE `shops`
  ADD CONSTRAINT `fk_shops_account` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
