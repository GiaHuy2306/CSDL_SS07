DROP DATABASE bai02_ss07;
CREATE DATABASE bai02_ss07;
USE bai02_ss07;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0)
);

INSERT INTO products (name, price) VALUES
('Laptop Dell', 15000000),
('Chuột Logitech', 350000),
('Bàn phím cơ', 1200000),
('Màn hình 24 inch', 3200000),
('Tai nghe Gaming', 950000),
('Webcam HD', 700000),
('USB 64GB', 250000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(2, 5, 1),
(3, 1, 1),
(3, 4, 2),
(4, 6, 1);

SELECT *
FROM products
WHERE product_id IN (
    SELECT product_id
    FROM order_items
);
