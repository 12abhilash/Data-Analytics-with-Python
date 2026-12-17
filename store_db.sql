
-- =====================================
-- MYSQL PRACTICAL 1: STORE DATABASE
-- =====================================

-- 1. Display existing databases
SHOW DATABASES;

-- 2. Create database
CREATE DATABASE IF NOT EXISTS store_db;

-- 3. Select database
USE store_db;

-- 4. Create customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    signup_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

-- 5. Create products table
CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2),
    stock_quantity INT DEFAULT 0
);

-- 6. Create orders table
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 7. Display all tables
SHOW TABLES;

-- 8. Describe table structures
DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;

-- 9. Add phone number column
ALTER TABLE customers
ADD COLUMN phone_number VARCHAR(20);

-- 10. Check customers table
DESCRIBE customers;

-- 11. Remove phone number column
ALTER TABLE customers
DROP COLUMN phone_number;

-- 12. Modify product name column
ALTER TABLE products
MODIFY product_name VARCHAR(150);

-- 13. Check updated structures
DESCRIBE customers;
DESCRIBE products;

-- 14. Insert customer records
INSERT INTO customers
(full_name, email, signup_date, is_active)
VALUES
('ABC', 'abc@example.com', '2026-12-01', TRUE),
('Rahul', 'rahul@example.com', '2026-12-02', TRUE),
('Kiran', 'kiran@example.com', '2026-12-03', TRUE);

-- 15. Insert product records
INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000.00, 10),
('Mouse', 'Accessories', 500.00, 50),
('Keyboard', 'Accessories', 1200.00, 25);

-- 16. Insert order records
INSERT INTO orders
(customer_id, product_id, quantity)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1);

-- 17. Display all records
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

-- 18. Final database verification
SHOW DATABASES;
SHOW TABLES;


-- STORE DATABASE PRACTICAL
-- Date: 17-12-2026

USE store_db;

-- 1. Insert customers
INSERT INTO customers (full_name, email, signup_date)
VALUES ('ABC', 'ABC@EXAMPLE.COM', '2026-12-01');

INSERT INTO customers (full_name, email, signup_date)
VALUES ('EGH', 'efg@EXAMPLE.COM', '2026-02-01');

-- 2. Insert products
INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES ('Wireless', 'Electronics', 25.50, 40);

INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES ('Wire', 'abc', 25.50, 40);

-- 3. Insert orders
INSERT INTO orders
(customer_id, product_id, quantity)
VALUES (1, 1, 1);

INSERT INTO orders
(customer_id, product_id, quantity)
VALUES (1, 2, 1);

-- 4. Display all customers
SELECT * FROM customers;

-- 5. Display all products
SELECT * FROM products;

-- 6. Display all orders
SELECT * FROM orders;

-- 7. Display product name and price
SELECT product_name, price FROM products;

-- 8. Update product price and stock
UPDATE products
SET price = 29.99, stock_quantity = 38
WHERE product_id = 1;

-- 9. Delete order
DELETE FROM orders
WHERE order_id = 3;

-- 10. Insert desk lamp
INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES ('Desk Lamp', 'Home Office', 35.00, 20);

-- 11. Insert a new customer
INSERT INTO customers
(full_name, email, signup_date)
VALUES ('YOUR NAME', 'your@email.com', CURDATE());

-- 12. Update customer active status
UPDATE customers
SET is_active = FALSE
WHERE customer_id = 2;

-- 13. Delete Coffee Mug
DELETE FROM products
WHERE product_name = 'Coffee Mug';

-- 14. Final output
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

