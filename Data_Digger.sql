-- Project: Data Digger (E-Commerce Store)

CREATE DATABASE IF NOT EXISTS data_digger;
USE data_digger;

-- creating tables

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Address VARCHAR(255)
);

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


-- Customers table

-- insert 5+ customers
INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', 'Navrangpura, Ahmedabad'),
('Bob', 'bob@gmail.com', 'CG Road, Ahmedabad'),
('Carol', 'carol@gmail.com', 'Sector 11, Gandhinagar'),
('David', 'david@gmail.com', 'SG Highway, Ahmedabad'),
('Eva', 'eva@gmail.com', 'Satellite, Ahmedabad'),
('Frank', 'frank@gmail.com', 'Maninagar, Ahmedabad');

-- all customers
SELECT * FROM Customers;

-- update address
UPDATE Customers SET Address = 'Prahlad Nagar, Ahmedabad' WHERE CustomerID = 2;

-- delete a customer
DELETE FROM Customers WHERE CustomerID = 6;

-- customers named Alice
SELECT * FROM Customers WHERE Name = 'Alice';


-- Products table (inserting products before orders because of foreign keys)

INSERT INTO Products (ProductName, Price, Stock) VALUES
('Wireless Mouse', 799, 50),
('Mechanical Keyboard', 2499, 30),
('USB-C Cable', 349, 100),
('Bluetooth Speaker', 1499, 20),
('Laptop Stand', 999, 15),
('Phone Case', 299, 0);

-- products sorted by price (high to low)
SELECT * FROM Products ORDER BY Price DESC;

-- update price of a product
UPDATE Products SET Price = 849 WHERE ProductID = 1;

-- delete product if out of stock
DELETE FROM Products WHERE Stock = 0;

-- price between 500 and 2000
SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

-- most expensive and cheapest product
SELECT MAX(Price) AS MaxPrice, MIN(Price) AS MinPrice FROM Products;


-- Orders table

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 1497),
(2, CURDATE() - INTERVAL 10 DAY, 2499),
(3, CURDATE() - INTERVAL 20 DAY, 2498),
(1, CURDATE() - INTERVAL 45 DAY, 2597),
(4, CURDATE() - INTERVAL 60 DAY, 2998),
(5, CURDATE() - INTERVAL 2 DAY, 1846),
(2, CURDATE() - INTERVAL 1 DAY, 1000);

-- orders of customer 1
SELECT * FROM Orders WHERE CustomerID = 1;

-- update total amount of an order
UPDATE Orders SET TotalAmount = 1200 WHERE OrderID = 7;

-- delete an order
DELETE FROM Orders WHERE OrderID = 7;

-- orders in last 30 days
SELECT * FROM Orders WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- highest, lowest and average order amount
SELECT MAX(TotalAmount) AS Highest,
       MIN(TotalAmount) AS Lowest,
       AVG(TotalAmount) AS Average
FROM Orders;


-- OrderDetails table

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
(6, 3, 3, 1047);

-- details of order 1
SELECT * FROM OrderDetails WHERE OrderID = 1;

-- total revenue
SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;

-- top 3 most ordered products
SELECT p.ProductName, SUM(od.Quantity) AS TotalOrdered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalOrdered DESC
LIMIT 3;

-- how many times product 1 has been sold
SELECT COUNT(*) AS TimesSold FROM OrderDetails WHERE ProductID = 1;
