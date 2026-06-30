-- ==========================================
-- ONLINE FOOD ORDERING SYSTEM PROJECT
-- ==========================================

-- STEP 1 : CREATE DATABASE

CREATE DATABASE FoodOrderingSystem;

USE FoodOrderingSystem;

-- ==========================================
-- STEP 2 : CREATE TABLES
-- ==========================================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Food_Items (
    food_id INT PRIMARY KEY,
    food_name VARCHAR(50),
    price DECIMAL(10,2),
    restaurant_id INT,
    FOREIGN KEY (restaurant_id)
    REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    food_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),
    FOREIGN KEY (food_id)
    REFERENCES Food_Items(food_id)
);

-- ==========================================
-- STEP 3 : INSERT DATA
-- ==========================================

INSERT INTO Customers VALUES
(101,'Venkatesh','Dharmapuri'),
(102,'Mukesh','Chennai'),
(103,'Arun','Coimbatore'),
(104,'bala','Trichy'),
(105,'Kumar','Salem');

INSERT INTO Restaurants VALUES
(1,'Malaysian','Chennai'),
(2,'CafeKing','Madurai'),
(3,'CovaiKitchen','Coimbatore');

INSERT INTO Food_Items VALUES
(11,'Dosa',80,1),
(12,'Burger',150,2),
(13,'Pizza',250,3),
(14,'Idli',40,1),
(15,'Chicken Bucket',500,2);

INSERT INTO Orders VALUES
(1001,101,11,2,'2026-06-25'),
(1002,102,12,1,'2026-06-25'),
(1003,103,13,3,'2026-06-25'),
(1004,104,14,5,'2026-06-25'),
(1005,105,15,1,'2026-06-25');

-- ==========================================
-- STEP 4 : VIEW ALL TABLES
-- ==========================================

SELECT * FROM Customers;
SELECT * FROM Restaurants;
SELECT * FROM Food_Items;

SELECT * FROM Orders;

SELECT
c.customer_id,c.customer_name,
f.food_name,
o.quantity,o.order_date
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Food_Items f
ON o.food_id = f.food_id;

-- ==========================================
-- STEP 6 : CUSTOMER + RESTAURANT + FOOD
-- ==========================================

SELECT
c.customer_id,c.customer_name,
r.restaurant_name,
f.food_name,
o.quantity,o.order_date
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Food_Items f
ON o.food_id = f.food_id
JOIN Restaurants r
ON f.restaurant_id = r.restaurant_id;

-- ==========================================
-- STEP 7 : TOTAL BILL OF EACH CUSTOMER
-- ==========================================

SELECT
c.customer_name,
f.food_name,
o.quantity,
(f.price * o.quantity) AS Total_Bill
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Food_Items f
ON o.food_id = f.food_id;

-- ==========================================
-- STEP 8 : TOTAL REVENUE
-- ==========================================

SELECT
SUM(f.price * o.quantity) AS Total_Revenue
FROM Orders o
JOIN Food_Items f
ON o.food_id = f.food_id;

-- ==========================================
-- STEP 9 : MOST EXPENSIVE FOOD
-- ==========================================

SELECT *
FROM Food_Items
ORDER BY price DESC
LIMIT 1;

-- ==========================================
-- STEP 10 : FOOD PRICE GREATER THAN 100
-- ==========================================

SELECT *
FROM Food_Items
WHERE price > 100;

-- ==========================================
-- STEP 11 : CUSTOMER FROM CHENNAI
-- ==========================================

SELECT *
FROM Customers
WHERE city = 'Chennai';

-- ==========================================
-- STEP 12 : UPDATE CUSTOMER NAME
-- ==========================================

UPDATE Customers
SET customer_name = 'Rahul'
WHERE customer_id = 101;

-- ==========================================
-- STEP 13 : DELETE CUSTOMER
-- ==========================================

DELETE FROM Customers
WHERE customer_id = 105;

-- ==========================================
-- STEP 14 : COUNT TOTAL CUSTOMERS
-- ==========================================

SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- ==========================================
-- STEP 15 : CREATE VIEW
-- ==========================================

CREATE VIEW CustomerOrderView AS
SELECT
c.customer_name,
f.food_name,
o.quantity
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Food_Items f
ON o.food_id = f.food_id;

-- VIEW OUTPUT

SELECT * FROM CustomerOrderView;