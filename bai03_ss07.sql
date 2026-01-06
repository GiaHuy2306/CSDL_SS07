CREATE DATABASE bai03_ss07;
USE bai03_ss07;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-01', 200000),
(2, '2025-01-03', 450000),
(3, '2025-01-05', 300000),
(4, '2025-01-06', 800000),
(5, '2025-01-08', 150000);

SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);
