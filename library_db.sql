
-- =====================================
-- MYSQL PRACTICAL 2: LIBRARY DATABASE
-- =====================================

-- 1. Display databases
SHOW DATABASES;

-- 2. Create library database
CREATE DATABASE IF NOT EXISTS library_db;

-- 3. Select database
USE library_db;

-- 4. Create book table
CREATE TABLE IF NOT EXISTS book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(120),
    author VARCHAR(100),
    published_date DATE,
    price DECIMAL(10,2)
);

-- 5. Describe book table
DESCRIBE book;

-- 6. Add genre column
ALTER TABLE book
ADD COLUMN genre VARCHAR(50);

-- 7. Check updated table structure
DESCRIBE book;

-- 8. Insert sample book records
INSERT INTO book
(title, author, published_date, price, genre)
VALUES
('Wings of Fire', 'A.P.J. Abdul Kalam',
 '1999-01-01', 350.00, 'Biography'),

('The Alchemist', 'Paulo Coelho',
 '1988-01-01', 250.00, 'Fiction'),

('Atomic Habits', 'James Clear',
 '2018-10-16', 450.00, 'Self Help');

-- 9. Display all book records
SELECT * FROM book;

-- 10. Display all tables
SHOW TABLES;



-- LIBRARY DATABASE PRACTICAL
-- Date: 17-12-2026

-- 1. Create database
CREATE DATABASE IF NOT EXISTS library_db;

-- 2. Select database
USE library_db;
