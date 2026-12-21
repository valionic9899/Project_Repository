-- SQL SUBQUERY

-- 1. sql subqueries in FROM clause
-- TASK: Find the products that have a price higher than the average price of all products

-- STEP 2: Main query
SELECT 
*
FROM
	(
	-- Step 1: Subquery:
	SELECT 
		ProductID,
		Price,
		AVG(Price) OVER () AvgPrice
	FROM Sales.Products
	) AS p
WHERE Price > AvgPrice;


-- TASK Rank the customer based on their total sales
-- STEP 2: 
SELECT 
	*,
	RANK() OVER(ORDER BY TotalSales DESC) AS CustomerSales
FROM
(
	-- STEP 1: Subquery
	SELECT 
		CustomerID,
		SUM(Sales) TotalSales
	FROM Sales.Orders
	GROUP BY CustomerID
) AS t

-- Subquery in SELECT Clause:
-- Task: Show the Product names, ID's, Prices and Total number of orders.
-- Main query
SELECT 
	ProductID,
	Product,
	Price,
		( --SUBQUERY
		SELECT
		COUNT(*)
		FROM Sales.Orders
		) AS TotalOrders
FROM Sales.Products;

--SUBQUERY
SELECT
COUNT(*)
FROM Sales.Orders;

-- 3. Join Subquery:
-- Used to prepare the data (Filtering or Aggregation) before joining it with other tables

-- TASK: Show all customer details and find the total orders for each customer.

SELECT 
c.*,
o.TotalOrders
FROM Sales.Customers c
LEFT JOIN 
	(
		SELECT 
			CustomerID,
			COUNT(Sales) AS TotalOrders
		FROM Sales.Orders
		GROUP BY CustomerID
	) AS o
ON c.CustomerID = o.CustomerID;

-- 4. Subquery in WHERE Clause;
-- Used for complex filtering and logic makes query more dynamic.

-- TASK: Find the products that have a price higher than the average price of all products.

SELECT 
	ProductID,
	Price,
	(
	-- subquery
	SELECT
		AVG(Price) 
	FROM Sales.Products) AvgPrice

FROM Sales.Products
WHERE Price >	( -- subquery
				SELECT
					AVG(Price) AvgPrice
				FROM Sales.Products
				)

-- TASK: Show details of Orders made by customers in germany:
SELECT 
	*
FROM Sales.orders
WHERE CustomerID IN (
				SELECT 
					CustomerID
				FROM Sales.Customers
				WHERE Country = 'Germany' 
					);
-- TASK: Show details of Orders made by customers that are not in germany:
SELECT 
	*
FROM Sales.orders
WHERE CustomerID NOT IN (
				SELECT 
					CustomerID
				FROM Sales.Customers
				WHERE Country = 'Germany' 
					);
-- Another Solution
SELECT 
	*
FROM Sales.orders
WHERE CustomerID IN (
				SELECT 
					CustomerID
				FROM Sales.Customers
				WHERE Country != 'Germany' 
					);

-- 5. ANY Operator in WHERE CLAUSE.
-- Checs if the value matches ANY value within a list.

-- TASK: Find female employees whose salary is greater than the 
-- Salaries of any Male employees.

SELECT 
	FirstName,
	Salary
FROM Sales.Employees
WHERE	Gender = 'F' AND
		Salary > ANY (
				SELECT Salary 
				FROM Sales.Employees 
				WHERE Gender = 'M' 
				) ;

SELECT 
	*
FROM Sales.Employees
WHERE Gender = 'M' ;

-- 5. ALL Operator in WHERE CLAUSE.
-- Checs if the value matches ALL value within a list.
-- TASK: Find female employees whose salary is greater than the 
-- Salaries of all Male employees.
SELECT 
	FirstName,
	Salary
FROM Sales.Employees
WHERE	Gender = 'F' AND
		Salary > ALL (
				SELECT Salary 
				FROM Sales.Employees 
				WHERE Gender = 'M' 
				) ;

SELECT 
	*
FROM Sales.Employees
WHERE Gender = 'M' ;

-- 6. Correlated and Non-Correlated.
-- Show all customer details and find the total orders of each customer.
-- Main Query
SELECT 
*,
 ( -- Subquery
	SELECT 
		COUNT(*)
	FROM Sales.Orders AS o
	WHERE c.CustomerID = o.CustomerID
  ) AS TotalSales
FROM Sales.Customers AS c;


SELECT 
	COUNT(*)
FROM Sales.Orders

-- EXISTS Operator in correlated subquery:
-- Check if a subquery returns any rows.
-- TASK: Show details of Orders made by customers that are from germany:

-- Main query
SELECT *
FROM Sales.Orders AS o
WHERE EXISTS (
			-- Subquery
			SELECT 1
			FROM Sales.Customers AS c
			WHERE Country = 'Germany'
			AND o.CustomerID = c.CustomerID
			);
-- TASK: Show details of Orders made by customers that are not from germany:

-- Main query
SELECT *
FROM Sales.Orders AS o
WHERE NOT EXISTS (
			-- Subquery
			SELECT 1
			FROM Sales.Customers AS c
			WHERE Country = 'Germany'
			AND o.CustomerID = c.CustomerID
			);
