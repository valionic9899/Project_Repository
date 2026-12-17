USE MyDatabase;

-- LEFT ANTI JOIN
SELECT *
FROM customers as c
LEFT JOIN orders as o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL

-- RIGTH ANTI JOIN
SELECT *
FROM customers as c
RIGHT JOIN orders as o
ON c.id = o.customer_id
WHERE c.id IS NULL

-- LEFT ANTI JOIN sames result as from the RIGHT ANTI JOIN
SELECT *
FROM orders as o
LEFT JOIN customers as c
ON c.id = o.customer_id
WHERE c.id IS NULL

-- FULL ANTI JOIN
SELECT *
FROM orders AS o
FULL JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL 
OR o.customer_id IS NULL


-- EXERCISE
/* Get all customers along with their orders, but only for customers who 
have placed an order using Inner Join */
-- Check first the target output
SELECT * 
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id

-- EXERCISE
/* Get all customers along with their orders, but only for customers who 
have placed an order without using Inner Join */
SELECT * 
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NOT NULL AND
o.customer_id IS NOT NULL; 
-- Another Solution
SELECT * 
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL

-- CROSS JOIN / CARTESIAN JOIN
SELECT *
FROM orders
CROSS JOIN customers


