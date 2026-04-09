# 🗃️ Data Digger

A professional **MySQL project** that designs, populates, and queries a ***complete company database*** — covering customers, orders, products, and order details through ***real-world SQL operations***.

---

## 📌 Project Overview

**Data Digger** is a ***structured SQL project*** built on **MySQL** that simulates a real-world ***company data management system***. The project creates a fully relational database — `Company_data` — consisting of **4 interconnected tables**: `Customer`, `Orders`, `Product`, and `Order_Details`.

The project demonstrates a ***complete SQL workflow*** — from *database creation* and *table design* to *data insertion*, *CRUD operations*, *aggregate functions*, *joins*, *subqueries*, and *advanced filtering* — making it a strong **portfolio-ready SQL project** that showcases ***real database engineering skills***.

> **Database:** `Company_data` | **Tables:** 4 | **Total SQL Operations:** 30+

---

## ✨ Features

- 🏗️ **Database & Table Creation** — Creates `Company_data` database with ***4 normalized tables*** using proper *data types*, *constraints*, and *PRIMARY KEY AUTO_INCREMENT*
- 🔗 **Foreign Key Relationships** — `Orders` references `Customer`, `Order_Details` references both `Orders` and `Product` — forming a ***fully relational schema***
- ➕ **Data Insertion** — Populates all 4 tables with ***realistic sample data*** using `INSERT INTO`
- 🔍 **Advanced SELECT Queries** — Filters using `WHERE`, `BETWEEN`, `ORDER BY`, `LIMIT`, and *date-based filtering* with `DATE_SUB()`
- ✏️ **UPDATE Operations** — Modifies *customer addresses*, *order amounts*, and *product prices* using `WHERE` conditions
- 🗑️ **DELETE Operations** — Removes records by *ID* and by *condition* (e.g., delete out-of-stock products)
- 📊 **Aggregate Functions** — Computes `MAX()`, `MIN()`, `AVG()`, `SUM()`, and `COUNT()` across tables
- 🏆 **GROUP BY & Rankings** — Identifies ***top 3 best-selling products*** by quantity using `GROUP BY` + `ORDER BY` + `LIMIT`
- 🔎 **Subqueries** — Retrieves *most expensive* and *least expensive* products using ***nested SELECT statements***
- 💰 **Revenue Analysis** — Calculates ***total revenue*** from all orders using `SUM(Subtotal)`

---

## 🗄️ Database Schema

The `Company_data` database follows a ***normalized relational structure*** with **4 tables** and **3 foreign key relationships**:

```
Customer
├── Customer_id (PK, AUTO_INCREMENT)
├── Name
├── Email
└── Address

Orders
├── Order_id (PK, AUTO_INCREMENT)
├── Customer_id (FK → Customer)
├── Order_date
└── Total_amount

Product
├── Product_id (PK, AUTO_INCREMENT)
├── Product_name
├── Price
└── Stock

Order_Details
├── Order_Detail_id (PK, AUTO_INCREMENT)
├── Order_id (FK → Orders)
├── Product_id (FK → Product)
├── Quantity
└── Subtotal
```

**Relationships:**
- ***Customer*** → ***Orders*** — One customer can place *many orders* (`1:N`)
- ***Orders*** → ***Order_Details*** — One order can have *many detail lines* (`1:N`)
- ***Product*** → ***Order_Details*** — One product can appear in *many order details* (`1:N`)

---

## 📊 Tables & Data

> *All 4 tables shown below with their actual data after CRUD operations have been applied.*

---

### 👤 Customer Table

The `Customer` table stores ***basic customer information***. After inserting 5 customers, `Customer_id = 2` *(Sarah Johnson)* was ***deleted*** and `Customer_id = 1` *(John Smith)* had their address ***updated to San Francisco***. The final table reflects these real-world CRUD operations.

![Customer Table](Tables/customer.PNG)

| Column | Type | Constraint |
|--------|------|-----------|
| `Customer_id` | INT | PRIMARY KEY, AUTO_INCREMENT |
| `Name` | VARCHAR(50) | NOT NULL |
| `Email` | VARCHAR(50) | NOT NULL |
| `Address` | VARCHAR(100) | NOT NULL |

---

### 📦 Orders Table

The `Orders` table records ***customer purchase transactions*** linked via `Customer_id` as a **Foreign Key**. `Order_id = 2` was ***deleted*** and `Order_id = 1` had its `Total_amount` ***updated from 250.50 to 275.00***. The table also supports *date-based filtering* and *aggregate analysis*.

![Orders Table](Tables/orders.PNG)

| Column | Type | Constraint |
|--------|------|-----------|
| `Order_id` | INT | PRIMARY KEY, AUTO_INCREMENT |
| `Customer_id` | INT | FOREIGN KEY → Customer |
| `Order_date` | DATE | — |
| `Total_amount` | DECIMAL(10,2) | — |

---

### 🛍️ Order Details Table

The `Order_Details` table acts as a ***junction table*** linking `Orders` and `Product` — storing the *quantity* and *subtotal* for each product within an order. It enables ***revenue analysis*** via `SUM(Subtotal)` and ***best-seller ranking*** via `GROUP BY Product_id`.

![Order Details Table](Tables/order_details.PNG)

| Column | Type | Constraint |
|--------|------|-----------|
| `Order_Detail_id` | INT | PRIMARY KEY, AUTO_INCREMENT |
| `Order_id` | INT | FOREIGN KEY → Orders |
| `Product_id` | INT | FOREIGN KEY → Product |
| `Quantity` | INT | — |
| `Subtotal` | DECIMAL(10,2) | — |

---

### 📱 Product Table

The `Product` table stores ***inventory information*** for all available products. The `Laptop` price was ***updated from 999.99 to 899.99***. Products are sortable by price, filterable by price range using `BETWEEN`, and can be ranked using *subqueries*.

![Product Table](Tables/product.PNG)

| Column | Type | Constraint |
|--------|------|-----------|
| `Product_id` | INT | PRIMARY KEY, AUTO_INCREMENT |
| `Product_name` | VARCHAR(50) | NOT NULL |
| `Price` | DECIMAL(10,2) | NOT NULL |
| `Stock` | INT | NOT NULL |

---

## 🧠 Concepts Used

- 🏗️ **DDL (Data Definition Language)** — `CREATE DATABASE`, `CREATE TABLE`, `DROP DATABASE IF EXISTS` with *data types* and *constraints*
- ✏️ **DML (Data Manipulation Language)** — `INSERT INTO`, `UPDATE SET`, `DELETE FROM` with `WHERE` conditions
- 🔍 **DQL (Data Query Language)** — `SELECT` with `WHERE`, `ORDER BY`, `BETWEEN`, `LIMIT`, `DATE_SUB()`
- 🔗 **Foreign Keys & Referential Integrity** — `FOREIGN KEY REFERENCES` linking all 4 tables into a ***relational schema***
- 📊 **Aggregate Functions** — `MAX()`, `MIN()`, `AVG()`, `SUM()` for *order analysis* and *revenue calculation*
- 🏆 **GROUP BY & Ranking** — `GROUP BY` + `ORDER BY` + `LIMIT` for ***top-selling product*** identification
- 🔎 **Subqueries** — *Nested SELECT statements* to find ***most/least expensive products*** in a single query
- 📅 **Date Functions** — `DATE_SUB(CURDATE(), INTERVAL 30 DAY)` for ***dynamic date-based filtering***
- 🔒 **Constraints** — `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `FOREIGN KEY` for ***data integrity***
- 🗂️ **Database Normalization** — Data split across ***4 related tables*** avoiding redundancy

---

## ▶️ How to Run

**Requirements:**
- ***MySQL 8.0 or higher*** installed
- ***MySQL Workbench*** or any SQL client (DBeaver, TablePlus, etc.)

**Option 1 — MySQL Workbench:**
```sql
-- Step 1: Open MySQL Workbench
-- Step 2: Go to File → Open SQL Script
-- Step 3: Select Data_Digger_.sql
-- Step 4: Click the ⚡ Execute button
```

**Option 2 — MySQL Command Line:**
```bash
mysql -u root -p < Data_Digger_.sql
```

**Option 3 — Run manually:**
```sql
-- Paste the contents of Data_Digger_.sql into your SQL editor
-- Run each section step by step
```

> 💡 The script starts with `DROP DATABASE IF EXISTS Company_data` — so it ***safely resets*** the database every time you run it!

---

## 📂 Program Flow

> **SQL Execution Pipeline Summary:**
> - 🟢 **Start** → `DROP DATABASE IF EXISTS` → `CREATE DATABASE Company_data` → `USE Company_data`
> - 👤 **Customer Table** → `CREATE` → `INSERT` (5 rows) → `SELECT *` → `UPDATE address` → `DELETE id=2` → `SELECT WHERE Name`
> - 📦 **Orders Table** → `CREATE` (with FK) → `INSERT` (5 rows) → `SELECT WHERE Customer_id` → `UPDATE amount` → `DELETE id=2` → `DATE_SUB filter` → `MAX/MIN/AVG`
> - 📱 **Product Table** → `CREATE` → `INSERT` (5 rows) → `SELECT ORDER BY Price DESC` → `UPDATE price` → `DELETE WHERE Stock=0` → `BETWEEN filter` → *Subquery* most/least expensive
> - 🧾 **Order_Details Table** → `CREATE` (with 2 FKs) → `INSERT` (5 rows) → `SELECT WHERE Order_id` → `SUM(Subtotal)` → `GROUP BY` top 3 → `COUNT by Product_id`
> - ⏹ **End** → All queries executed successfully

---

## 👨‍💻 Developer Notes & Code Highlights

### 🔗 Foreign Key Relationship Setup
```sql
CREATE TABLE Orders (
    Order_id INT PRIMARY KEY AUTO_INCREMENT,
    Customer_id INT,
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);
```
> The `FOREIGN KEY` constraint ensures ***referential integrity*** — you cannot insert an order for a `Customer_id` that doesn't exist in the `Customer` table. This is the backbone of a ***relational database***.

---

### 📅 Dynamic Date Filtering
```sql
SELECT * FROM Orders
WHERE Order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
```
> `DATE_SUB(CURDATE(), INTERVAL 30 DAY)` ***dynamically calculates*** a date 30 days before today — making this query *always current* without hardcoding any date. This is a real-world pattern used in ***business reporting systems***.

---

### 🔎 Subquery for Most & Least Expensive Product
```sql
SELECT
    (SELECT Product_name FROM Product ORDER BY Price DESC LIMIT 1) AS Most_Expensive_Product,
    (SELECT Product_name FROM Product ORDER BY Price ASC LIMIT 1) AS Least_Expensive_Product;
```
> Two ***nested SELECT subqueries*** run independently inside a single outer SELECT — returning both results in ***one clean row***. This avoids writing two separate queries.

---

### 🏆 Top 3 Best-Selling Products
```sql
SELECT Product_id, SUM(Quantity) AS Total_Quantity_Sold
FROM Order_Details
GROUP BY Product_id
ORDER BY Total_Quantity_Sold DESC
LIMIT 3;
```
> `GROUP BY Product_id` ***aggregates all sales per product***, `SUM(Quantity)` totals units sold, `ORDER BY DESC` ranks from highest to lowest, and `LIMIT 3` returns ***only the top 3*** — a classic e-commerce analytics query.

---

## 📜 License

This project is licensed under the **MIT License** — *free to use, modify, and distribute.*

---

> Built with 🗄️ **MySQL** & 💻 **SQL**
