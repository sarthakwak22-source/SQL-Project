CREATE DATABASE Ecommerce_Analytics;

USE Ecommerce_Analytics;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    registration_date DATE
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);



CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),
    stock INT,
    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);


CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);


CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);



CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);



CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50),
    joining_date DATE
);


CREATE TABLE Reviews (
    review_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    rating INT,
    review_date DATE,
    comments VARCHAR(255),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);


INSERT INTO Customers VALUES
(1,'Rahul','rahul@gmail.com',25,'Male','Pune','Maharashtra','2024-01-10'),
(2,'Priya','priya@gmail.com',28,'Female','Mumbai','Maharashtra','2024-02-15'),
(3,'Amit','amit@gmail.com',32,'Male','Nashik','Maharashtra','2024-03-20'),
(4,'Sneha','sneha@gmail.com',24,'Female','Nagpur','Maharashtra','2024-04-05'),
(5,'Rohit','rohit@gmail.com',30,'Male','Pune','Maharashtra','2024-05-12'),
(6,'Neha','neha@gmail.com',27,'Female','Mumbai','Maharashtra','2024-06-18'),
(7,'Vikas','vikas@gmail.com',35,'Male','Nashik','Maharashtra','2024-07-22'),
(8,'Pooja','pooja@gmail.com',26,'Female','Pune','Maharashtra','2024-08-10'),
(9,'Karan','karan@gmail.com',29,'Male','Nagpur','Maharashtra','2024-09-15'),
(10,'Anjali','anjali@gmail.com',23,'Female','Mumbai','Maharashtra','2024-10-20');


INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Fashion'),
(3,'Home Appliances'),
(4,'Books'),
(5,'Sports');


INSERT INTO Products VALUES
(101,'Laptop',1,55000,10),
(102,'Mobile',1,20000,20),
(103,'Headphones',1,2500,50),
(104,'Shoes',2,3000,30),
(105,'Watch',2,5000,25),
(106,'Washing Machine',3,25000,8),
(107,'Refrigerator',3,35000,12),
(108,'SQL Book',4,800,100),
(109,'Cricket Bat',5,1500,40),
(110,'Football',5,1000,60);


INSERT INTO Orders VALUES
(201,1,'2025-01-10','Delivered'),
(202,2,'2025-01-12','Delivered'),
(203,1,'2025-02-15','Delivered'),
(204,3,'2025-02-20','Cancelled'),
(205,4,'2025-03-05','Delivered'),
(206,5,'2025-03-10','Pending'),
(207,6,'2025-04-12','Delivered'),
(208,7,'2025-04-18','Delivered'),
(209,8,'2025-05-20','Cancelled'),
(210,9,'2025-05-25','Delivered'),
(211,10,'2025-06-10','Delivered'),
(212,2,'2025-06-15','Delivered'),
(213,5,'2025-07-10','Delivered'),
(214,1,'2025-07-20','Delivered'),
(215,6,'2025-08-05','Pending');


INSERT INTO Order_Items VALUES
(1,201,101,1,55000),
(2,201,103,2,2500),
(3,202,102,1,20000),
(4,203,104,2,3000),
(5,204,105,1,5000),
(6,205,106,1,25000),
(7,206,108,3,800),
(8,207,107,1,35000),
(9,208,109,2,1500),
(10,209,110,1,1000),
(11,210,105,2,5000),
(12,211,103,1,2500),
(13,212,101,1,55000),
(14,213,102,2,20000),
(15,214,108,5,800),
(16,215,104,1,3000);


INSERT INTO Payments VALUES
(301,201,60000,'UPI','Completed'),
(302,202,20000,'Card','Completed'),
(303,203,6000,'UPI','Completed'),
(304,204,5000,'Cash','Refunded'),
(305,205,25000,'Card','Completed'),
(306,206,2400,'UPI','Pending'),
(307,207,35000,'Net Banking','Completed'),
(308,208,3000,'UPI','Completed'),
(309,209,1000,'Cash','Refunded'),
(310,210,10000,'Card','Completed'),
(311,211,2500,'UPI','Completed'),
(312,212,55000,'Card','Completed'),
(313,213,40000,'UPI','Completed'),
(314,214,4000,'Cash','Completed'),
(315,215,3000,'UPI','Pending');


INSERT INTO Employees VALUES
(1,'Arjun','Sales',35000,'Pune','2023-01-10'),
(2,'Meera','HR',40000,'Mumbai','2023-02-15'),
(3,'Sanjay','IT',55000,'Pune','2022-05-20'),
(4,'Kavita','Finance',45000,'Nashik','2023-06-10'),
(5,'Aakash','Sales',38000,'Mumbai','2024-01-15');


INSERT INTO Reviews VALUES
(1,1,101,5,'2025-01-15','Excellent laptop'),
(2,2,102,4,'2025-01-20','Good mobile'),
(3,1,103,5,'2025-02-10','Great sound'),
(4,4,106,4,'2025-03-15','Good product'),
(5,6,107,5,'2025-04-20','Excellent'),
(6,7,109,3,'2025-04-25','Average product'),
(7,9,105,4,'2025-05-30','Nice watch'),
(8,10,103,5,'2025-06-15','Very good');


-- 1. Display all customers
SELECT * FROM Customers;

-- 2. Display all products
SELECT * FROM Products;

-- 3. Find customers from Pune
SELECT *
FROM Customers
WHERE city = 'Pune';

-- 4. Find products above 10000
SELECT *
FROM Products
WHERE price > 10000;

-- 5. Find the highest-priced product
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 1;

-- 6. Count total customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- 7. Find average product price
SELECT AVG(price) AS Average_Price
FROM Products;

-- 8. Find products with low stock
SELECT *
FROM Products
WHERE stock < 15;



SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;


SELECT
    p.product_name,
    c.category_name,
    p.price
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;


SELECT
    c.customer_name,
    o.order_id,
    p.amount,
    p.payment_method,
    p.payment_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Payments p
ON o.order_id = p.order_id;


SELECT
    c.customer_name
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;



SELECT
    SUM(amount) AS Total_Revenue
FROM Payments
WHERE payment_status = 'Completed';


SELECT
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS Total_Spending
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Spending DESC
LIMIT 5;


SELECT
    MONTH(o.order_date) AS Sales_Month,
    SUM(oi.quantity * oi.unit_price) AS Total_Sales
FROM Orders o
JOIN Order_Items oi
ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY MONTH(o.order_date)
ORDER BY Sales_Month;


SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS Total_Sales
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.city
ORDER BY Total_Sales DESC;


SELECT
    p.product_name,
    SUM(oi.quantity) AS Total_Quantity
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
JOIN Orders o
ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY Total_Quantity DESC
LIMIT 5;


SELECT
    ROUND(
        SUM(CASE WHEN status = 'Cancelled'
            THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Cancelled_Percentage
FROM Orders;


SELECT
    AVG(order_total) AS Average_Order_Value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM Orders o
    JOIN Order_Items oi
    ON o.order_id = oi.order_id
    WHERE o.status = 'Delivered'
    GROUP BY o.order_id
) AS Order_Summary;


SELECT MAX(price) AS Second_Highest_Price
FROM Products
WHERE price < (
    SELECT MAX(price)
    FROM Products
);


SELECT
    c.customer_name,
    COUNT(o.order_id) AS Total_Orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;


SELECT
    product_name,
    price,
    DENSE_RANK() OVER (
        ORDER BY price DESC
    ) AS Product_Rank
FROM Products;


SELECT
    p.product_name
FROM Products p
LEFT JOIN Order_Items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;



WITH Customer_Spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS Total_Spending
    FROM Customers c
    JOIN Orders o
    ON c.customer_id = o.customer_id
    JOIN Order_Items oi
    ON o.order_id = oi.order_id
    WHERE o.status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM Customer_Spending
WHERE Total_Spending > (
    SELECT AVG(Total_Spending)
    FROM Customer_Spending
);


CREATE VIEW Sales_Report AS
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS Total_Amount
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';



SELECT * FROM Sales_Report;


DELIMITER //

CREATE PROCEDURE Get_Customer_Orders(
    IN customerID INT
)
BEGIN
    SELECT
        c.customer_name,
        o.order_id,
        o.order_date,
        o.status
    FROM Customers c
    JOIN Orders o
    ON c.customer_id = o.customer_id
    WHERE c.customer_id = customerID;
END //

DELIMITER ;


CALL Get_Customer_Orders(1);



CREATE INDEX idx_customer_city
ON Customers(city);

CREATE INDEX idx_order_date
ON Orders(order_date);

CREATE INDEX idx_order_status
ON Orders(status);

CREATE INDEX idx_product_category
ON Products(category_id);


SELECT COUNT(*) FROM Customers;
SELECT COUNT(*) FROM Products;
SELECT COUNT(*) FROM Categories;
SELECT COUNT(*) FROM Orders;
SELECT COUNT(*) FROM Order_Items;
SELECT COUNT(*) FROM Payments;
SELECT COUNT(*) FROM Employees;
SELECT COUNT(*) FROM Reviews;
