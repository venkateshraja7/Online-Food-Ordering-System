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



SELECT
SUM(f.price * o.quantity) AS Total_Revenue
FROM Orders o
JOIN Food_Items f
ON o.food_id = f.food_id;
