USE SalesDB
SELECT 
	OrderID,
	OrderDate,
	Shipdate,
	CreationTime
FROM Sales.Orders

-- YEAR, MONTH and DAY
SELECT 
	OrderDate,
	CreationTime,
	YEAR(OrderDate) AS YEAR,
	MONTH(OrderDate) AS MONTH,
	DAY(OrderDate) AS DAY
FROM Sales.Orders;

-- DATEPART()
SELECT 
	OrderDate,
	CreationTime,
	YEAR(OrderDate) AS YEAR,
	MONTH(OrderDate) AS MONTH,
	DAY(OrderDate) AS DAY,
	DATEPART(YEAR, CreationTime) AS Year_DP,
	DATEPART(MONTH, CreationTime) AS Month_DP,
	DATEPART(DAY, CreationTime) AS Day_DP,
	DATEPART(HOUR, CreationTime) AS Hr_DP,
	DATEPART(QUARTER, CreationTime) AS Qtr_DP,
	DATEPART(WEEKDAY, CreationTime) AS WD_DP,
	DATEPART(WEEK, CreationTime) AS Wk_DP
FROM Sales.Orders;

-- DATENAME()
SELECT 
	OrderDate,
	CreationTime,
	YEAR(OrderDate) AS YEAR,
	MONTH(OrderDate) AS MONTH,
	DAY(OrderDate) AS DAY,
	DATENAME(MONTH, CreationTime) AS Month_DN,
	DATENAME(WEEKDAY, CreationTime) AS WD_DN
FROM Sales.Orders;

-- DATETRUNC()
SELECT 
	OrderDate,
	CreationTime,
	YEAR(OrderDate) AS YEAR,
	MONTH(OrderDate) AS MONTH,
	DAY(OrderDate) AS DAY,
	DATETRUNC(MINUTE, CreationTime) AS Mnt_DT,
	DATETRUNC(DAY, CreationTime) AS Day_DT,
	DATETRUNC(HOUR, CreationTime) AS Hour_DT
FROM Sales.Orders;

-- EOMONTH: Returns the end of a month
SELECT 
	OrderID,
	CreationTime,
	EOMONTH(CreationTime) AS End_Of_Month,
	CAST(DATETRUNC(Month, CreationTime) AS DATE) AS Start_Of_Month
FROM Sales.Orders;

-- Data Aggregation
/* Task: How many orders are place each year? */
SELECT
	YeAR(OrderDate),
	COUNT(*)
FROM Sales.Orders
GROUP BY YEAR(OrderDate);

-- Data Aggregation
/* Task: How many orders are place each Month? */
SELECT
	MONTH(OrderDate) AS Month,
	COUNT(*) AS Monthly_Orders
FROM Sales.Orders
GROUP BY MONTH(OrderDate);

-- Data Aggregation
/* Task: How many orders are place each Month as string? */
SELECT
	DATENAME(MONTH, OrderDate) AS Month,
	COUNT(*) AS Monthly_Orders
FROM Sales.Orders
GROUP BY DATENAME(MONTH, OrderDate);

-- Data Filtering (A use case
/* Task: Show all orders that were place during the month of February */
SELECT *
FROM Sales.Orders
WHERE MONTH(OrderDate) = 2
