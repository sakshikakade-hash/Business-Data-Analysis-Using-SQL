
CREATE DATABASE IF NOT EXISTS business_analysis;
USE business_analysis;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT IGNORE INTO customers VALUES
(1, 'Aarav', 'Mumbai', 22, 'Male'),
(2, 'Priya', 'Pune', 24, 'Female'),
(3, 'Rahul', 'Navi Mumbai', 25, 'Male'),
(4, 'Sneha', 'Thane', 21, 'Female'),
(5, 'Amit', 'Panvel', 28, 'Male'),
(6, 'Neha', 'Mumbai', 23, 'Female'),
(7, 'Rohan', 'Pune', 26, 'Male'),
(8, 'Pooja', 'Thane', 22, 'Female'),
(9, 'Karan', 'Panvel', 30, 'Male'),
(10, 'Anjali', 'Navi Mumbai', 24, 'Female');

INSERT IGNORE INTO products VALUES
(101, 'Laptop', 'Electronics', 45000, 10),
(102, 'Mobile', 'Electronics', 20000, 15),
(103, 'Headphones', 'Accessories', 1500, 25),
(104, 'Keyboard', 'Accessories', 800, 30),
(105, 'Monitor', 'Electronics', 12000, 8);

INSERT IGNORE INTO orders VALUES
(201, 1, 101, 1, '2026-11-20'),
(202, 2, 102, 2, '2026-11-21'),
(203, 3, 103, 1, '2026-11-22'),
(204, 4, 104, 3, '2026-11-23'),
(205, 5, 105, 1, '2026-11-24');

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

SELECT * FROM customers WHERE city = 'Mumbai';
SELECT * FROM customers WHERE age > 23;
SELECT * FROM customers WHERE gender = 'Female';
SELECT * FROM customers ORDER BY age ASC;

SELECT COUNT(*) AS Total_Customers FROM customers;
SELECT AVG(age) AS Average_Age FROM customers;
SELECT MAX(age) AS Maximum_Age FROM customers;
SELECT MIN(age) AS Minimum_Age FROM customers;
SELECT SUM(age) AS Total_Age FROM customers;

SELECT city, COUNT(*) AS Total_Customers
FROM customers
GROUP BY city;

SELECT category, COUNT(*) AS Total_Products,
AVG(price) AS Average_Price
FROM products
GROUP BY category;

SELECT
    orders.order_id,
    customers.customer_name,
    products.product_name,
    products.price,
    orders.quantity,
    orders.order_date
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id
INNER JOIN products
ON orders.product_id = products.product_id;

SELECT
    products.product_name,
    SUM(orders.quantity) AS Total_Quantity,
    products.price,
    SUM(orders.quantity * products.price) AS Total_Sales
FROM orders
INNER JOIN products
ON orders.product_id = products.product_id
GROUP BY products.product_name, products.price;

SELECT
    products.product_name,
    SUM(orders.quantity * products.price) AS Total_Sales
FROM orders
INNER JOIN products
ON orders.product_id = products.product_id
GROUP BY products.product_name
ORDER BY Total_Sales DESC
LIMIT 1;

SELECT
    customers.customer_name,
    COUNT(orders.order_id) AS Total_Orders
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.customer_name
ORDER BY Total_Orders DESC;

SELECT
    MONTHNAME(order_date) AS Month_Name,
    SUM(quantity * (
        SELECT price FROM products
        WHERE products.product_id = orders.product_id
    )) AS Monthly_Sales
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

SELECT
    SUM(orders.quantity * products.price) AS Total_Revenue
FROM orders
INNER JOIN products
ON orders.product_id = products.product_id;

SELECT
    COUNT(DISTINCT orders.order_id) AS Total_Orders,
    SUM(orders.quantity) AS Total_Products_Sold,
    SUM(orders.quantity * products.price) AS Total_Revenue,
    AVG(products.price) AS Average_Product_Price
FROM orders
INNER JOIN products
ON orders.product_id = products.product_id;

