
-- Data Digger
-- E-commerce database using MySQL


CREATE DATABASE IF NOT EXISTS data_digger;
USE data_digger;


-- creating tables

DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;


CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Address VARCHAR(255)
);


CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT
);


CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
    ON DELETE CASCADE
);


CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
    ON DELETE CASCADE,
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);


-- adding some customers

INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', 'Navrangpura, Ahmedabad'),
('Bob', 'bob@gmail.com', 'CG Road, Ahmedabad'),
('Carol', 'carol@gmail.com', 'Gandhinagar'),
('David', 'david@gmail.com', 'SG Highway, Ahmedabad'),
('Eva', 'eva@gmail.com', 'Satellite, Ahmedabad'),
('Frank', 'frank@gmail.com', 'Maninagar, Ahmedabad');


-- adding products

INSERT INTO Products (ProductName, Price, Stock) VALUES
('Wireless Mouse', 799, 50),
('Mechanical Keyboard', 2499, 30),
('USB-C Cable', 349, 100),
('Bluetooth Speaker', 1499, 20),
('Laptop Stand', 999, 15),
('Phone Case', 299, 0);


-- adding orders

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2026-12-05', 1497),
(2, '2026-11-30', 2499),
(3, '2026-11-20', 2498),
(1, '2026-10-26', 2597),
(4, '2026-10-11', 2998),
(5, '2026-12-08', 1846),
(2, '2026-12-09', 1000),
(6, '2026-12-10', 799);


-- order details

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 1, 799),
(1, 3, 2, 698),
(2, 2, 1, 2499),
(3, 4, 1, 1499),
(3, 5, 1, 999),
(4, 5, 1, 999),
(4, 1, 2, 1598),
(5, 4, 2, 2998),
(6, 1, 1, 799),
(6, 3, 3, 1047),
(8, 1, 1, 799);


-- checking all records

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;


-- using where and operators

-- finding Alice

SELECT * FROM Customers
WHERE Name = 'Alice';


-- Alice from Navrangpura

SELECT * FROM Customers
WHERE Name = 'Alice'
AND Address = 'Navrangpura, Ahmedabad';


-- customers from CG Road or Satellite

SELECT * FROM Customers
WHERE Address = 'CG Road, Ahmedabad'
OR Address = 'Satellite, Ahmedabad';


-- orders which are not above 2000

SELECT * FROM Orders
WHERE NOT TotalAmount > 2000;


-- order by and limit

SELECT * FROM Products
ORDER BY Price DESC;


SELECT * FROM Customers
ORDER BY Name;


-- showing only 3 expensive products

SELECT * FROM Products
ORDER BY Price DESC
LIMIT 3;


-- checking orders by date

SELECT * FROM Orders
WHERE OrderDate >= '2026-11-10';


-- aggregate functions

SELECT
MAX(Price) AS HighestPrice,
MIN(Price) AS LowestPrice,
AVG(Price) AS AveragePrice
FROM Products;


SELECT
SUM(Stock) AS TotalStock,
COUNT(*) AS TotalProducts
FROM Products;


SELECT
MAX(TotalAmount) AS HighestOrder,
MIN(TotalAmount) AS LowestOrder,
AVG(TotalAmount) AS AverageOrder
FROM Orders;


-- group by

-- total orders and spending of each customer

SELECT CustomerID,
COUNT(*) AS TotalOrders,
SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID
ORDER BY TotalOrders DESC;


-- customers who spent more than 2000

SELECT CustomerID,
SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID
HAVING SUM(TotalAmount) > 2000;


-- total revenue

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;


-- how many products were sold

SELECT ProductID,
SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalSold DESC;


-- top 3 most ordered products

SELECT ProductID,
SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalSold DESC
LIMIT 3;


-- products sold more than 2 times

SELECT ProductID,
SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
HAVING SUM(Quantity) > 2;


-- checking product 1 orders

SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 1;


-- details of order 1

SELECT * FROM OrderDetails
WHERE OrderID = 1;


-- orders of customer 1

SELECT * FROM Orders
WHERE CustomerID = 1;


-- updating records

-- changing Bob's address

UPDATE Customers
SET Address = 'Prahlad Nagar, Ahmedabad'
WHERE CustomerID = 2;


-- changing mouse price

UPDATE Products
SET Price = 849
WHERE ProductID = 1;


-- updating order amount

UPDATE Orders
SET TotalAmount = 1200
WHERE OrderID = 7;


-- checking updated data

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;


-- deleting records

-- deleting product which is out of stock

DELETE FROM Products
WHERE Stock = 0;


-- deleting order 7

DELETE FROM Orders
WHERE OrderID = 7;


-- checking order details after deletion

SELECT * FROM OrderDetails
WHERE OrderID = 7;


-- deleting Frank's account
-- his order will also be deleted because of cascade

DELETE FROM Customers
WHERE CustomerID = 6;


SELECT * FROM Orders
WHERE CustomerID = 6;


-- giving read permission to another user

CREATE USER IF NOT EXISTS 'digger_reader'@'localhost'
IDENTIFIED BY 'Digger@123';


GRANT SELECT ON data_digger.*
TO 'digger_reader'@'localhost';


-- checking user permissions

SHOW GRANTS FOR 'digger_reader'@'localhost';


-- taking back the permission

REVOKE SELECT ON data_digger.*
FROM 'digger_reader'@'localhost';


SHOW GRANTS FOR 'digger_reader'@'localhost';

