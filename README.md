=======================================
## ONLINE FOOD ORDERING SYSTEM--
=======================================



## Project Overview

Online Food Ordering System is a SQL-based database project used to manage customers, restaurants, food items, and customer orders.

This project demonstrates real-world food ordering operations and helps understand database relationships and SQL queries.

---

## Database Name

FoodOrderingSystem


## Tables Used

### 1. Customers
Stores customer information.

Columns:
- customer_id
- customer_name
- city

### 2. Restaurants
Stores restaurant details.

Columns:
- restaurant_id
- restaurant_name
- location

### 3. Food_Items
Stores food item information.

Columns:
- food_id
- food_name
- price
- restaurant_id

### 4. Orders
Stores customer order details.

Columns:
- order_id
- customer_id
- food_id
- quantity
- order_date

---

## SQL Concepts Covered

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- INSERT INTO
- UPDATE
- DELETE
- SELECT
- WHERE
- ORDER BY
- INNER JOIN
- SUM()
- COUNT()
- CREATE VIEW

---

## Features

- Manage Customers
- Manage Restaurants
- Manage Food Items
- Place Orders
- Calculate Total Bill
- Generate Revenue Report
- View Customer Order History

---

## Sample Queries

### View All Customers

```sql
SELECT * FROM Customers;
```

### Customer Order Details

```sql
SELECT
c.customer_name,
f.food_name,
o.quantity
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Food_Items f
ON o.food_id = f.food_id;
```

### Total Revenue

```sql
SELECT
SUM(f.price * o.quantity) AS Total_Revenue
FROM Orders o
JOIN Food_Items f
ON o.food_id = f.food_id;
```

---

## Project Structure

Online-Food-Ordering-System

- schema.sql
- data.sql
- queries.sql
- README.md

---

## Tools Used

- MySQL
- MySQL Workbench
- GitHub

---