-- Complete ecommerce_pos database with seller accounts and corresponding shops
-- Import this file into phpMyAdmin as a fresh database setup.
-- Demo seller password for all seller accounts: Seller@123
-- All seller/shop details are fictional sample data.

CREATE DATABASE IF NOT EXISTS `ecommerce_pos`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `ecommerce_pos`;

SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';
SET NAMES utf8mb4;

-- Drop tables in dependency order so this file can be re-imported cleanly.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `payments`;
DROP TABLE IF EXISTS `checkout_items`;
DROP TABLE IF EXISTS `checkouts`;
DROP TABLE IF EXISTS `products`;
DROP TABLE IF EXISTS `shops`;
DROP TABLE IF EXISTS `accounts`;
SET FOREIGN_KEY_CHECKS = 1;

-- Accounts table stores customer and seller account details.
CREATE TABLE `accounts` (
  `user_id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_accounts_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- One shop per seller account.
CREATE TABLE `shops` (
  `shop_id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `shop_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_description` text COLLATE utf8mb4_unicode_ci,
  `shop_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_number` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`shop_id`),
  UNIQUE KEY `uq_shops_user` (`user_id`),
  UNIQUE KEY `uq_shops_name` (`shop_name`),
  CONSTRAINT `fk_shops_account` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`user_id`)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Products belong to a shop. shop_id is nullable for products not yet assigned.
CREATE TABLE `products` (
  `product_id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `shop_id` int UNSIGNED DEFAULT NULL,
  `sku` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stock_quantity` int UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `uq_products_sku` (`sku`),
  KEY `idx_products_shop` (`shop_id`),
  CONSTRAINT `fk_products_shop` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`shop_id`)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `checkouts` (
  `checkout_id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `checkout_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `checkout_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tax_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`checkout_id`),
  UNIQUE KEY `uq_checkouts_number` (`checkout_number`),
  KEY `idx_checkouts_user_date` (`user_id`,`checkout_date`),
  CONSTRAINT `fk_checkouts_account` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`user_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `checkout_items` (
  `checkout_item_id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `checkout_id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`checkout_item_id`),
  KEY `idx_items_checkout` (`checkout_id`),
  KEY `idx_items_product` (`product_id`),
  CONSTRAINT `fk_items_checkout` FOREIGN KEY (`checkout_id`) REFERENCES `checkouts` (`checkout_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `payments` (
  `payment_id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `checkout_id` int UNSIGNED NOT NULL,
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `transaction_reference` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `uq_payments_reference` (`transaction_reference`),
  KEY `idx_payments_checkout` (`checkout_id`),
  KEY `idx_payments_status` (`payment_status`),
  CONSTRAINT `fk_payments_checkout` FOREIGN KEY (`checkout_id`) REFERENCES `checkouts` (`checkout_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seller accounts. Shared demo password: Seller@123
INSERT INTO `accounts` (`user_id`, `full_name`, `email`, `password_hash`, `role`) VALUES
(1, 'Angela Mae Santos', 'angela.santos@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(2, 'Joshua Miguel Reyes', 'joshua.reyes@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(3, 'Sofia Claire Mendoza', 'sofia.mendoza@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(4, 'Daniel Cruz', 'daniel.cruz@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(5, 'Isabella Garcia', 'isabella.garcia@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(6, 'Nathaniel Flores', 'nathaniel.flores@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(7, 'Camille Rivera', 'camille.rivera@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(8, 'Gabriel Bautista', 'gabriel.bautista@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(9, 'Mikaela Torres', 'mikaela.torres@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller'),
(10, 'Paolo Villanueva', 'paolo.villanueva@example.test', '$2y$12$6cHnd0w5A/Cye8ZzF9la/uTx0AWdilyvCHTBAhTivUx7pxceTQI9S', 'seller');

-- Each shop is linked to its seller using user_id.
INSERT INTO `shops` (`shop_id`, `user_id`, `shop_name`, `shop_description`, `shop_address`, `contact_number`, `status`) VALUES
(1, 1, 'Angelas Fashion Hub', 'Affordable everyday clothing, tops, and fashion accessories.', 'Unit 1, Sample Commercial Center, Imus, Cavite', '0917-000-1001', 'active'),
(2, 2, 'TechCorner PH', 'Computer accessories, keyboards, mice, cables, and gadgets.', 'Unit 2, Sample Commercial Center, Imus, Cavite', '0917-000-1002', 'active'),
(3, 3, 'Sofia Beauty Finds', 'Beauty essentials, skincare, and personal care products.', 'Unit 3, Sample Commercial Center, Dasmarinas, Cavite', '0917-000-1003', 'active'),
(4, 4, 'Daily Home Supplies', 'Useful home, kitchen, and cleaning essentials.', 'Unit 4, Sample Commercial Center, Bacoor, Cavite', '0917-000-1004', 'active'),
(5, 5, 'Bella Bags and More', 'Bags, wallets, pouches, and travel accessories.', 'Unit 5, Sample Commercial Center, General Trias, Cavite', '0917-000-1005', 'active'),
(6, 6, 'ActiveLife Sports', 'Sportswear, fitness accessories, and outdoor essentials.', 'Unit 6, Sample Commercial Center, Imus, Cavite', '0917-000-1006', 'active'),
(7, 7, 'Camilles Kitchen', 'Kitchen tools, dining items, and cooking accessories.', 'Unit 7, Sample Commercial Center, Tagaytay, Cavite', '0917-000-1007', 'active'),
(8, 8, 'GameZone Supplies', 'Gaming accessories, controllers, headsets, and collectibles.', 'Unit 8, Sample Commercial Center, Silang, Cavite', '0917-000-1008', 'active'),
(9, 9, 'GreenLeaf Living', 'Reusable items, organizers, and eco-friendly daily products.', 'Unit 9, Sample Commercial Center, Dasmarinas, Cavite', '0917-000-1009', 'active'),
(10, 10, 'PetBuddy Store', 'Pet food, toys, grooming tools, and everyday pet supplies.', 'Unit 10, Sample Commercial Center, Bacoor, Cavite', '0917-000-1010', 'active');

-- Check seller accounts and their linked shops after import.
SELECT u.`user_id`, u.`full_name`, u.`email`, u.`role`, s.`shop_id`, s.`shop_name`, s.`status`
FROM `accounts` AS u
LEFT JOIN `shops` AS s ON s.`user_id` = u.`user_id`
WHERE u.`role` = 'seller'
ORDER BY u.`user_id`;
