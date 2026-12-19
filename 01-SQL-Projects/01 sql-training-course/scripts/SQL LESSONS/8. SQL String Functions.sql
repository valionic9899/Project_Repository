-- STRING FUNCTION
-- 1. CONCAT() frunction

SELECT *
FROM Sales.Employees

SELECT
	FirstName,
	LastName,
	CONCAT(FirstName, ' ', LastName) AS FullName
FROM Sales.Employees;

-- 2. Upper and Lower
SELECT
	FirstName,
	LastName,
	CONCAT(UPPER(FirstName), ' ',LOWER(LastName)) AS FullName
FROM Sales.Employees;

-- 3. TRIM
SELECT 
	FirstName,
	TRIM (FirstName) AS Trimmed_Name,
FROM Sales.Customers;

-- 4. REPLACE
SELECT 
	OrderDate,
	REPLACE(OrderDate, '-', '/') AS ORDER_DATE
FROM Sales.Orders;

-- 5. LEFT and RIGHT
SELECT 
	FirstName,
	CONCAT(LEFT(FirstName, 1), RIGHT(LastName, 1)) AS Initials
FROM Sales.Customers;

-- 6. SUBSTRING
SELECT 
	OrderStatus,
	SUBSTRING(OrderStatus, 2, 2) AS OrderSats
FROM Sales.Orders
-- 6.b Dynamic SUBSTRING
SELECT 
	OrderStatus,
	SUBSTRING(OrderStatus, 2, LEN(OrderStatus)) AS OrderStats
FROM Sales.Orders