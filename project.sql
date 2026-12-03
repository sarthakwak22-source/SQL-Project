CREATE DATABASE sales_project;

USE sales_project;
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    product VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    order_date DATE
);

INSERT INTO sales VALUES
(1, 'Rahul', 'Laptop', 'Electronics', 2, 50000, '2026-01-10'),
(2, 'Priya', 'Mobile', 'Electronics', 3, 20000, '2026-01-12'),
(3, 'Amit', 'Chair', 'Furniture', 4, 3000, '2026-02-05'),
(4, 'Sneha', 'Table', 'Furniture', 2, 8000, '2026-02-15'),
(5, 'Rahul', 'Mobile', 'Electronics', 1, 20000, '2026-03-01');

select * from sales;

SELECT SUM(quantity * price) AS total_revenue
FROM sales;

SELECT product,
       SUM(quantity) AS total_quantity
FROM sales
GROUP BY product
ORDER BY total_quantity DESC;

SELECT
    MONTH(order_date) AS month,
    SUM(quantity * price) AS revenue
FROM sales
GROUP BY MONTH(order_date)
ORDER BY month;