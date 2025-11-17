-- TASK 3: MySQL SQL file for Data Analysis (ecommerce_db)
-- Run these commands in MySQL Workbench (or mysql CLI)

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- USERS TABLE
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    signup_date DATE
);

-- ORDERS TABLE
CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- PRODUCTS TABLE
CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150),
    price DECIMAL(10,2)
);

-- SAMPLE DATA INSERTS (run these after creating tables)
INSERT INTO users (name, email, signup_date) VALUES
('Arun','arun@example.com','2024-01-12'),
('Nisha','nisha@example.com','2024-02-05'),
('Rahul','rahul@example.com','2024-02-10'),
('Priya','priya@example.com','2024-03-01'),
('Kavya','kavya@example.com','2024-03-05'),
('Vikram','vikram@example.com','2024-03-07'),
('Sana','sana@example.com','2024-03-10'),
('Imran','imran@example.com','2024-03-12'),
('Meera','meera@example.com','2024-03-15'),
('Rohan','rohan@example.com','2024-03-18');

INSERT INTO orders (user_id, amount, order_date) VALUES
(1, 1200.00, '2024-03-02'),
(1, 800.00,  '2024-03-05'),
(2, 500.00,  '2024-03-10'),
(3, 1500.00, '2024-03-11'),
(4, 900.00,  '2024-03-12'),
(5, 50.00,   '2024-03-13'),
(6, 2500.00, '2024-03-14'),
(7, 300.00,  '2024-03-15'),
(8, 700.00,  '2024-03-16'),
(9, 1100.00, '2024-03-17'),
(10, 40.00,  '2024-03-18'),
(2, 750.00,  '2024-03-20'),
(3, 200.00,  '2024-03-21'),
(6, 100.00,  '2024-03-22'),
(1, 60.00,   '2024-03-23');

INSERT INTO products (name, price) VALUES
('Laptop Bag', 999.00),
('Bluetooth Mouse', 599.00),
('Keyboard', 1299.00);

-- EXAMPLE QUERIES (copy-paste to run in Workbench)
-- 1. Simple select
SELECT * FROM users;

-- 2. WHERE filter (orders > 500)
SELECT * FROM orders WHERE amount > 500;

-- 3. ORDER BY amount desc
SELECT * FROM orders ORDER BY amount DESC;

-- 4. GROUP BY revenue per user
SELECT user_id, SUM(amount) AS total_revenue
FROM orders
GROUP BY user_id;

-- 5. INNER JOIN users with orders
SELECT u.name, u.email, o.order_id, o.amount, o.order_date
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id;

-- 6. LEFT JOIN users with orders (shows users without orders as well)
SELECT u.name, o.order_id, o.amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

-- 7. ARPU (Average Revenue Per User)
SELECT AVG(user_total) AS ARPU FROM (
    SELECT user_id, SUM(amount) AS user_total FROM orders GROUP BY user_id
) AS t;

-- 8. Subquery: users who spent above average total
SELECT user_id, SUM(amount) AS total_spent
FROM orders
GROUP BY user_id
HAVING SUM(amount) > (SELECT AVG(amount) FROM orders);

-- 9. Create view user_revenue_view
CREATE OR REPLACE VIEW user_revenue_view AS
SELECT user_id, SUM(amount) AS total_revenue FROM orders GROUP BY user_id;

-- 10. Create index to optimize lookups
CREATE INDEX idx_orders_user_id ON orders(user_id);

-- 11. NULL handling example (if amount could be NULL)
SELECT user_id, COALESCE(amount,0) AS fixed_amount FROM orders;
