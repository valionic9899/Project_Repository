/* Window functions:
two parts: 
	1. window() function
		1. aggregate function
		2. Rank Functions
		3. Analytical Functions 
	2. Over() clause
		1. PARTITION BY Clause
		2. ORDER BY clause
		3. FRAME Clause
			1.1. ROWS/RANGE BETWEEN CURRENT ROW AND CURRENT ROW
			1.2. ROWS/RANGE BETWEEN CURRENT ROW AND N FOLLOWING
			1.3. ROWS/RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
			2.1. ROWS/RANGE BETWEEN N PRECEDING AND N FOLLOWING
			2.2. ROWS/RANGE BETWEEN N PRECEDING AND UNBOUNDED FOLLOWING
			3.1. ROWS/RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
		 DEFAULT SETTINGS:
		 1. When you did not used ORDER BY:
			ROWS/RANGE BETWEEN N PRECEDING AND CURRENT ROW
		2. When you used ORDER BY:
			ROWS/RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
*/

-- Partition by clause
SELECT * FROM Sales.Orders

-- Find the total sales for all product
SELECT 
	OrderID,
	ProductID,
	Sales,
	SUM (Sales) OVER () TotalSales
FROM Sales.Orders;

-- Find the total sales for each product
SELECT 
	OrderID,
	ProductID,
	Sales,
	SUM (Sales) OVER () TotalSales,
	SUM (Sales) OVER (PARTITION BY ProductID) as SalesByProductID
FROM Sales.Orders;

-- Find the total sales for each combination of product and order status

SELECT 
	OrderID,
	ProductID,
	Sales,
	OrderStatus,
	SUM (Sales) OVER () TotalSales,
	SUM(Sales) OVER (PARTITION BY ProductID) Sales_by_ProductID,
	SUM(Sales) OVeR( PARTITION BY ProductID, OrderStatus) Sales_by_OrderType
FROM Sales.Orders;

--Additionally provide details such order Id, order date
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	OrderStatus,
	SUM (Sales) OVER () TotalSales,
	SUM(Sales) OVER (PARTITION BY ProductID) Sales_by_ProductID,
	SUM(Sales) OVeR( PARTITION BY ProductID, OrderStatus) Sales_by_OrderType
FROM Sales.Orders;

-- ORDER BY Clause
SELECT 
	OrderID,
	OrderDate,
	Sales,
	RANK() OVER(ORDER BY Sales ASC) RankSales
FROM Sales.Orders;

-- FRAME Clause
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	OrderStatus,
	SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders;

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	OrderStatus,
	SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) TotalSales,
	SUM (Sales) OVER (PARTITION BY OrderStatus) AS TotalSales2	-- The Default when you dont use order by is this line
FROM Sales.Orders;

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	OrderStatus,
	SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) TotalSales,
	SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate) AS TotalSales2	-- The Default when you use order by is this line.
FROM Sales.Orders;

--WINDOW Functions Limitations:
-- Can only be used with SELECT and ORDER BY clause
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	OrderStatus,
	SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) TotalSales,
	SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate) AS TotalSales2
FROM Sales.Orders
ORDER BY SUM (Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate);

-- Nested WINDOW Functions are NOT ALLOWED
-- SQL Execute window function after WHERE Clause
-- WINDOW Function can be used together with GROUP BY in the same query ONLY IF
-- the same columns are used.
-- Example: Rank Customers based on their total Sales
SELECT
	CustomerID,
	SUM(Sales) TotalSales,
	RANK() OVER(ORDER BY SUM(Sales) DESC)
FROM Sales.Orders
GROUP BY CustomerID;

