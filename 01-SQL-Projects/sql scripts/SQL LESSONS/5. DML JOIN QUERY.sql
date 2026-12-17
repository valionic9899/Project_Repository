-- NO JOIN
/* Two results no need to combine */
SELECT *
FROM customers;
SELECT * 
FROM orders;

-- INNER JOIN
SELECT*
FROM customers
INNER JOIN orders
ON id = customer id

-- INNER JOIN
/* FILTER THE COLUMNS SHOWED ONLY */
SELECT 
customers.id, 
customers.first_name,
orders.order_id,
orders.sales
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id

-- INNER JOIN
/* FILTER THE COLUMNS SHOWED ONLY 
INCLUDING "AS" */
SELECT 
c.id, 
c.first_name,
o.order_id,
o.sales
FROM customers AS C
INNER JOIN orders AS o
ON c.id = o.customer_id

-- LEFT JOIN
/* FILTER THE COLUMNS SHOWED ONLY 
INCLUDING "AS" */
SELECT 
c.id, 
c.first_name,
o.order_id,
o.sales
FROM customers AS C
LEFT JOIN orders AS o
ON c.id = o.customer_id

-- RIGHT JOIN
/* FILTER THE COLUMNS SHOWED ONLY 
INCLUDING "AS" */
SELECT 
c.id, 
c.first_name,
o.order_id,
o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id

-- LEFT JOIN
/* FILTER THE COLUMNS SHOWED ONLY 
INCLUDING "AS" */
SELECT 
c.id, 
c.first_name,
o.order_id,
o.sales
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id

-- FULL JOIN
/* FILTER THE COLUMNS SHOWED ONLY 
INCLUDING "AS" */
SELECT 
c.id, 
c.first_name,
o.order_id,
o.sales
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id

