CREATE DATABASE bai01_ss07;
USE bai01_ss07;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (name, email) VALUES
('Nguyen Van A', 'a@gmail.com'),
('Tran Thi B', 'b@gmail.com'),
('Le Van C', 'c@gmail.com'),
('Pham Thi D', 'd@gmail.com'),
('Hoang Van E', 'e@gmail.com'),
('Do Thi F', 'f@gmail.com'),
('Bui Van G', 'g@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-01', 150000),
(2, '2025-01-03', 220000),
(1, '2025-01-05', 500000),
(3, '2025-01-06', 320000),
(5, '2025-01-07', 180000),
(2, '2025-01-10', 760000),
(6, '2025-01-12', 410000);

SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
);
