# 🔎 Data Digger — E-Commerce SQL Project

A hands-on **MySQL database project** that models a small e-commerce store and demonstrates how to create and manage relational tables, insert and update records, retrieve data, apply filters, calculate aggregates, and combine tables using foreign keys and `JOIN` operations.

> **Project type:** SQL / Database Management System (DBMS) learning project  
> **Database:** MySQL  
> **Main script:** [`Data_Digger.sql`](Data_Digger.sql)

## 📌 About the Project

**Data Digger** is a practical SQL project built around an e-commerce store. It uses four connected tables — `Customers`, `Orders`, `Products`, and `OrderDetails` — to represent customers, their orders, the products available in the store, and the products included in each order.

The SQL script creates the database and tables, inserts sample records, and runs queries that demonstrate common database operations. It is designed to provide practice with SQL syntax and relational database concepts using MySQL.

## 🎯 Project Objectives

- Create a relational database for a simple e-commerce store.
- Define primary keys and foreign-key relationships.
- Insert, retrieve, update, and delete records (CRUD operations).
- Filter and sort records using `WHERE`, `BETWEEN`, and `ORDER BY`.
- Work with dates using `CURDATE()` and `INTERVAL`.
- Use aggregate functions such as `MAX()`, `MIN()`, `AVG()`, `SUM()`, and `COUNT()`.
- Combine related records using `JOIN`, `GROUP BY`, and `LIMIT`.

## ✨ Features and SQL Concepts

| Concept | How it is used in this project |
|---|---|
| Database creation | Creates and selects the `data_digger` database |
| Table creation | Defines four relational tables |
| Primary keys | Uses auto-incrementing ID columns to identify records |
| Foreign keys | Connects customers to orders and orders/products to order details |
| INSERT | Adds sample customers, products, orders, and order details |
| SELECT | Retrieves all records or records matching a condition |
| UPDATE | Changes a customer address, product price, and order total |
| DELETE | Removes a customer, an out-of-stock product, and an order |
| WHERE / BETWEEN | Filters rows by customer, product, date, and price |
| ORDER BY | Sorts products by price in descending order |
| Date functions | Retrieves orders from the last 30 days using `CURDATE()` and `INTERVAL` |
| Aggregate functions | Calculates maximum, minimum, average, total revenue, and counts |
| JOIN | Combines `OrderDetails` with `Products` to rank products by quantity ordered |
| GROUP BY / LIMIT | Groups sales by product and returns the top three products |

## 🗂️ Database Schema

The database is named `data_digger` and contains four tables.

### 1. `Customers`

Stores customer information.

| Column | Data type | Description |
|---|---|---|
| `CustomerID` | `INT AUTO_INCREMENT` | Primary key |
| `Name` | `VARCHAR(100)` | Customer name; required |
| `Email` | `VARCHAR(150)` | Customer email; unique |
| `Address` | `VARCHAR(255)` | Customer address |

### 2. `Orders`

Stores orders placed by customers.

| Column | Data type | Description |
|---|---|---|
| `OrderID` | `INT AUTO_INCREMENT` | Primary key |
| `CustomerID` | `INT` | Foreign key referencing `Customers.CustomerID` |
| `OrderDate` | `DATE` | Date of the order |
| `TotalAmount` | `DECIMAL(10,2)` | Total order amount |

The `CustomerID` foreign key uses `ON DELETE CASCADE`, so deleting a customer also deletes that customer's related orders.

### 3. `Products`

Stores the products available in the store.

| Column | Data type | Description |
|---|---|---|
| `ProductID` | `INT AUTO_INCREMENT` | Primary key |
| `ProductName` | `VARCHAR(100)` | Product name; required |
| `Price` | `DECIMAL(10,2)` | Product price |
| `Stock` | `INT` | Available stock quantity |

### 4. `OrderDetails`

Stores the products and quantities included in each order.

| Column | Data type | Description |
|---|---|---|
| `OrderDetailID` | `INT AUTO_INCREMENT` | Primary key |
| `OrderID` | `INT` | Foreign key referencing `Orders.OrderID` |
| `ProductID` | `INT` | Foreign key referencing `Products.ProductID` |
| `Quantity` | `INT` | Quantity of the product in the order |
| `SubTotal` | `DECIMAL(10,2)` | Subtotal for that order-detail row |

The `OrderID` foreign key uses `ON DELETE CASCADE`. The `ProductID` foreign key references `Products.ProductID`.

### Relationship Overview

```text
Customers (1) ──────── (Many) Orders
                              |
                              | (1)
                              |
                              (Many) OrderDetails (Many) ─────── (1) Products
```

- One customer can have multiple orders.
- One order can contain multiple order-detail rows.
- One product can appear in multiple order-detail rows.

## 🧾 Sample Data Included

The SQL script contains sample `INSERT` statements for:

- **Customers:** 6 initial customer records.
- **Products:** 6 initial product records.
- **Orders:** 7 initial order records with dates relative to the day the script runs.
- **OrderDetails:** 10 order-detail records.

The script also runs `UPDATE` and `DELETE` statements after inserting sample records. Therefore, the final rows remaining in the tables are not necessarily the same as the number initially inserted.

## 🔍 Queries Demonstrated

### Customers

- Insert sample customers.
- Retrieve all customers.
- Update a customer's address.
- Delete a customer by `CustomerID`.
- Find customers whose name is `Alice`.

### Products

- Insert sample products.
- Retrieve products sorted by price in descending order.
- Update a product's price.
- Delete products whose stock is zero.
- Find products priced between ₹500 and ₹2,000.
- Find the maximum and minimum product prices using `MAX()` and `MIN()`.

### Orders

- Insert sample orders.
- Retrieve orders for a particular customer.
- Update an order's total amount.
- Delete an order by `OrderID`.
- Retrieve orders placed in the last 30 days.
- Calculate the highest, lowest, and average order amounts using `MAX()`, `MIN()`, and `AVG()`.

### OrderDetails and Sales Analysis

- Insert sample order-detail records.
- Retrieve all details for a specific order.
- Calculate total revenue from order-detail subtotals using `SUM()`.
- Find the top three products by total quantity ordered using `JOIN`, `GROUP BY`, `ORDER BY`, and `LIMIT`.
- Count the number of order-detail rows for a particular product using `COUNT()`.

> **Counting note:** The current `COUNT(*)` query counts matching `OrderDetails` rows for `ProductID = 1`. It does not add together the `Quantity` values. To calculate total units sold, use `SUM(Quantity)` instead.

## 🛠️ Requirements

- MySQL Server, or a compatible MySQL/MariaDB environment with foreign-key support.
- A SQL client such as MySQL Workbench, phpMyAdmin (included with XAMPP), or the MySQL command-line client.

No Python packages or Node.js dependencies are required. This repository contains a SQL script.

## 🚀 How to Run the Project

### Option 1: MySQL Workbench

1. Install and start MySQL Server.
2. Open MySQL Workbench and connect to your local MySQL instance.
3. Select **File → Open SQL Script**.
4. Open `Data_Digger.sql` from this repository.
5. Execute the script using the lightning-bolt **Execute** button.
6. Refresh the Schemas panel and verify that `data_digger` and its four tables have been created.

### Option 2: XAMPP and phpMyAdmin

1. Open the XAMPP Control Panel.
2. Start **MySQL**.
3. Open phpMyAdmin at `http://localhost/phpmyadmin/`.
4. Open the **SQL** tab and paste the contents of `Data_Digger.sql`, or use **Import** to select the SQL file.
5. Execute the script.
6. Refresh the database list and open `data_digger` to inspect its tables.

### Option 3: MySQL Command Line

From the directory containing the SQL file, run:

```bash
mysql -u root -p < Data_Digger.sql
```

Enter the MySQL password when prompted. If your local MySQL account does not use a password, omit `-p`.

## ✅ Verify the Database

After the script has executed, run these queries in your SQL client:

```sql
USE data_digger;

SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;
```

To view the top three products by total quantity ordered:

```sql
SELECT
    p.ProductName,
    SUM(od.Quantity) AS TotalOrdered
FROM OrderDetails AS od
JOIN Products AS p
    ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalOrdered DESC
LIMIT 3;
```

## ⚠️ Important Notes

- **Run on a fresh database:** The script uses `CREATE DATABASE IF NOT EXISTS`, but the four `CREATE TABLE` statements do not use `IF NOT EXISTS`. Running the full script again against tables that already exist will produce table-exists errors.
- **Sample data is inserted directly:** Re-running only the `INSERT` statements can create duplicate rows or trigger the unique constraint on customer email addresses.
- **The script changes data:** It intentionally includes `UPDATE` and `DELETE` examples. Review these statements before executing the script on any database containing data you need to keep.
- **Dates are relative:** The sample order dates use `CURDATE() - INTERVAL ... DAY`, so the dates change depending on when the script is executed. The “last 30 days” query is also relative to the current date.
- **Foreign-key behavior matters:** Deleting a customer cascades to their orders, and deleting an order cascades to its order details. The product foreign key does not specify `ON DELETE CASCADE`.
- **Revenue calculation:** The script calculates revenue as `SUM(SubTotal)` from `OrderDetails`. This is a sum of the stored detail subtotals; the script does not add a trigger to automatically synchronize `Orders.TotalAmount` with those subtotals.

## 📚 Learning Outcomes

By working through this project, learners can practice:

- Designing a relational database with primary and foreign keys.
- Understanding one-to-many relationships.
- Performing CRUD operations with MySQL.
- Writing conditional and date-based queries.
- Using aggregate functions for basic analysis.
- Combining tables with joins and grouping results.
- Understanding how foreign-key constraints affect deletion.

## 📁 Repository Structure

```text
Data_Digger/
├── Data_Digger.sql   # Database schema, sample data, and SQL queries
├── README.md         # Project documentation
└── LICENSE           # MIT License
```

## 👨‍💻 Author

**Rami-Manan**  
GitHub: [https://github.com/Rami-Manan](https://github.com/Rami-Manan)

## 📄 License

This project is distributed under the **MIT License**. See the [`LICENSE`](LICENSE) file for the full license text.

---

⭐ If this project helps you practice MySQL and relational database concepts, consider giving the repository a star.
