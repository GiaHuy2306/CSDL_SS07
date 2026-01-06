CREATE DATABASE bai06_ss07;
USE bai06_ss07;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-01', 200000),
(1, '2025-01-05', 300000),
(2, '2025-01-03', 150000),
(3, '2025-01-06', 500000),
(3, '2025-01-08', 400000),
(4, '2025-01-10', 250000),
(5, '2025-01-12', 700000);

SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS temp
);
