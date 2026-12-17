-- This is a practice query.
-- Practice 02 – Customer sales analysis
/* Business scenario
The BatteryCo Sales Manager wants to evaluate customer purchasing activity.
You are asked to generate a report showing each customer's purchasing performance.

		Customer ID
		Customer full name
		City
		Number of orders placed
		Total quantity purchased
		Total purchase amount 
		Calculate purchase amount using: qty * cust_price

Additional requirements:
- Include only customers who have placed at least one order.
- Display customers with total purchases greater than $10,000.
- Sort by total purchase amount, highest first.*/


SELECT 
    c.cust_id AS [Customer ID],
    CONCAT(c.fname, ' ', c.lname) AS [Customer Full Name],
    c.city AS [City],
    COUNT(DISTINCT o.order_id) AS [Number of Orders Placed],
    SUM(o.qty) AS [Total Quantity Purchased],
    SUM(o.qty * i.cust_price) AS [Total Purchase Amount]
FROM customers c
INNER JOIN orders o 
    ON c.cust_id = o.cust_id
INNER JOIN inventory i 
    ON o.stock_id = i.stock_id
GROUP BY 
    c.cust_id, 
    c.fname, 
    c.lname, 
    c.city
HAVING 
    SUM(o.qty * i.cust_price) > 10000
ORDER BY 
    [Total Purchase Amount] DESC;


/*
SElECT * FROM dbo.orders;

SElECT 	* FROM dbo.inventory;

SElECT 	* FROM dbo.customers;
*/