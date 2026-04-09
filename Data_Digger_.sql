-- Drop database 
DROP DATABASE IF EXISTS Company_data;

-- Database Creation
CREATE DATABASE Company_data;

-- Use the database
USE Company_data;

-- Customer Table Creation 
CREATE TABLE Customer (
    Customer_id INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(50) NOT NULL,
    Address VARCHAR(100) NOT NULL
);

-- Data Insertion
INSERT INTO Customer (Name, Email, Address) VALUES
('John Smith', 'john.smith@email.com', 'New York'),
('Sarah Johnson', 'sarah.j@email.com', 'Los Angeles'),
('Michael Chen', 'mchen@email.com', 'Chicago'),
('Emily Rodriguez', 'emily.r@email.com', 'Houston'),
('David Williams', 'david.w@email.com', 'Phoenix');

-- Retrieve all customer data
SELECT * FROM Customer;

-- Update customer address
UPDATE Customer
SET Address = 'San Francisco'
WHERE Customer_id = 1;

-- Delete a customer using id
DELETE FROM Customer
WHERE Customer_id = 2;

-- Display all customers whose name is Alice 
SELECT * FROM Customer
WHERE Name = 'Alice';

-- Orders Table Creation 
CREATE TABLE Orders (
    Order_id INT PRIMARY KEY AUTO_INCREMENT,
    Customer_id INT,
    Order_date DATE,
    Total_amount DECIMAL(10, 2),
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);

-- Data Insertion
INSERT INTO Orders (Customer_id, Order_date, Total_amount) VALUES
(1, '2024-01-15', 250.50),
(3, '2024-02-20', 1200.75),
(4, '2024-03-10', 89.99),
(5, '2024-03-25', 450.00),
(1, '2024-04-02', 325.25);

-- Retrieve all orders by a specific customer
SELECT * FROM Orders
WHERE Customer_id = 1;

-- Update order total amount
UPDATE Orders
SET Total_amount = 275.00
WHERE Order_id = 1;

-- Delete an order using id
DELETE FROM Orders
WHERE Order_id = 2;

-- Retrieve orders placed in last 30 days
SELECT * FROM Orders
WHERE Order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- Retrieve highest, lowest and average order amount using aggregate functions
SELECT 
    MAX(Total_amount) AS Highest_Order,
    MIN(Total_amount) AS Lowest_Order,
    AVG(Total_amount) AS Average_Order
FROM Orders;

-- Product Table Creation
CREATE TABLE Product (
    Product_id INT PRIMARY KEY AUTO_INCREMENT,
    Product_name VARCHAR(50) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL
);

-- Data Insertion
INSERT INTO Product (Product_name, Price, Stock) VALUES
('Laptop', 999.99, 50),
('Smartphone', 499.99, 100),
('Headphones', 199.99, 200),
('Tablet', 299.99, 75),
('Smartwatch', 149.99, 150);

-- Retrieve all products sorted by price in descending order
SELECT * FROM Product
ORDER BY Price DESC;

-- Update the price of a product
UPDATE Product
SET Price = 899.99
WHERE Product_id = 1;

-- Delete a product if it is out of stock
DELETE FROM Product
WHERE Stock = 0;

-- Retrieve products with price between 500 and 2000
SELECT * FROM Product
WHERE Price BETWEEN 500 AND 2000;

-- Retrieve most expensive and least expensive product
SELECT 
    (SELECT Product_name FROM Product ORDER BY Price DESC LIMIT 1) AS Most_Expensive_Product,
    (SELECT Product_name FROM Product ORDER BY Price ASC LIMIT 1) AS Least_Expensive_Product;

-- Order_Details Table Creation 
CREATE TABLE Order_Details (
    Order_Detail_id INT PRIMARY KEY AUTO_INCREMENT,
    Order_id INT,
    Product_id INT,
    Quantity INT,
    Subtotal DECIMAL(10, 2),
    FOREIGN KEY (Order_id) REFERENCES Orders(Order_id),
    FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
);

-- Data Insertion
INSERT INTO Order_Details (Order_id, Product_id, Quantity, Subtotal) VALUES
(1, 1, 1, 999.99),
(1, 3, 2, 399.98),
(3, 2, 1, 499.99),
(4, 4, 1, 299.99),
(5, 5, 2, 299.98);

-- Retrieve order details for a specific order
SELECT * FROM Order_Details
WHERE Order_id = 1;

-- Calculate total revenue generated from all orders using SUM()
SELECT SUM(Subtotal) AS Total_Revenue
FROM Order_Details;

-- Retrieve top 3 best selling products based on quantity sold
SELECT Product_id, SUM(Quantity) AS Total_Quantity_Sold
FROM Order_Details
GROUP BY Product_id
ORDER BY Total_Quantity_Sold DESC
LIMIT 3;

-- Count how many times a specific product has been sold
SELECT Product_id, SUM(Quantity) AS Total_Quantity_Sold
FROM Order_Details
WHERE Product_id = 1
GROUP BY Product_id;
