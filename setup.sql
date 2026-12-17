-- Run as root in Workbench or terminal: mysql -u root -p < sql/setup.sql
-- IMPORTANT: replace the password placeholder on your own machine. Never commit the real password.

-- 1. Separate database with utf8mb4
CREATE DATABASE IF NOT EXISTS canteen_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- 2. App user (not root) with only the rights the app needs
CREATE USER IF NOT EXISTS 'canteen_app'@'localhost' IDENTIFIED BY '<YOUR_STRONG_PASSWORD>';
GRANT SELECT, INSERT, UPDATE, DELETE ON canteen_db.* TO 'canteen_app'@'localhost';
FLUSH PRIVILEGES;

-- 3. Table with a primary key
USE canteen_db;
CREATE TABLE IF NOT EXISTS menu_items (
  item_id  INT AUTO_INCREMENT PRIMARY KEY,
  name     VARCHAR(60)  NOT NULL,
  category VARCHAR(30)  NOT NULL,
  price    DECIMAL(6,2) NOT NULL CHECK (price >= 0),
  veg      BOOLEAN      NOT NULL DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO menu_items (name, category, price, veg) VALUES
 ('Veg Biryani',   'Meals',     60.00, TRUE),
 ('Chicken Biryani','Meals',    90.00, FALSE),
 ('Masala Dosa',   'Tiffin',    40.00, TRUE),
 ('Idli (3 pcs)',  'Tiffin',    25.00, TRUE),
 ('Filter Coffee', 'Beverages', 15.00, TRUE);
