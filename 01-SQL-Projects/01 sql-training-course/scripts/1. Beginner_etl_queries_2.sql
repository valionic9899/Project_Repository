-- Task: Detect orders referencing customers who do not exist
-- Finding the missing reference records during ETL validation.
SELECT 
	o.order_id,
	o.cust_id,
	o.order_date
FROM dbo.orders AS o
LEFT JOIN dbo.customers AS c
ON o.cust_id = c.cust_id
WHERE c.cust_id IS NULL
ORDER BY o.order_id DESC

/*
Task 7 — Multi-table JOIN
Difficulty: Intermediate
Goal: Prepare an order-level dataset for reporting. 
- order_id
- order_date
- Customer first name as fname
- Customer last name as lname
- Inventory description
- Order quantity as qty
- Current cust_price
- Calculated order_amount using qty × cust_price*/

SELECT 
	o.order_id,
	o.order_date,
	c.fname,
	c.lname,
	i.description,
	o.qty,
	i.cust_price,
	(o.qty * i.cust_price) AS order_amount
FROM dbo.orders AS o
INNER JOIN dbo.customers AS c
ON o.cust_id = c.cust_id
INNER JOIN dbo.inventory AS i
ON o.stock_id = i.stock_id
ORDER BY order_amount DESC

/* 
Task 8 — Aggregate Customer Spending
Difficulty: Intermediate

Using dbo.orders and dbo.inventory, return 
- cust_id
- order_count
- total_quantity
- total_spent
*/

SELECT *
FROM dbo.orders;

SELECT * 
FROM dbo.inventory;

SELECT 
	o.cust_id,
	COUNT(order_id) AS order_count,
	SUM(o.qty) AS total_quantity,
	SUM(o.qty * i.cust_price) AS total_spent
FROM dbo.orders AS o
INNER JOIN dbo.inventory AS i
ON o.stock_id = i.stock_id
GROUP BY o.cust_id
HAVING COUNT(order_id) >= 3
ORDER BY total_spent DESC

/*
Task 9 — Conditional Aggregation
Difficulty: Intermediate
Goal: Build a customer spending summary for reporting.

Using dbo.orders and dbo.inventory, return
- cust_id
- order_count
- high_value_orders — count orders worth at least 1,000
- standard_orders — count orders worth less than 1,000
- total_spent 
*/

SELECT * FROM dbo.orders;
SELECT * FROM dbo.inventory;

SELECT 
	cust_id,
	COUNT(order_id) AS order_count,
	COUNT(CASE	WHEN ((o.qty * i.cust_price)>= 1000) THEN 1
				ELSE 0	
			END
			) AS high_value_orders,
	COUNT(CASE	WHEN ((o.qty * i.cust_price)< 1000) THEN 1
				ELSE 0
			END
			) AS standard_orders,
	SUM(o.qty * i.cust_price) AS total_spent
FROM dbo.orders AS o
INNER JOIN dbo.inventory AS i
ON o.stock_id = i.stock_id
GROUP BY o.cust_id
ORDER BY total_spent DESC