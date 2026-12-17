-- WINDOW FUNCTION (RANKING FUNCTIONS)
-- TWO TYPES: Integer based and Percentage Based

-- RANK()
-- Use cases:
-- 1. Top-N Analysis

-- Find the Highest sales for each product:
SELECT 
	OrderID,
	ProductID,
	Sales,
	RANK() OVER(PARTITION BY ProductID ORDER BY Sales) RankByProduct
FROM Sales.Orders;
--------------------------------------------------------------
-- ROW_NUMBER()
-- 2. Bottom-N Analysis
-- To help analyze the underperformance to manage risks and do optimizations

-- find the lowest 2 customers based on their total sales:
SELECT *
FROM
(
	SELECT
		CustomerID,
		SUM(Sales) TotalSales,
		ROW_NUMBER() OVER(ORDER BY SUM(Sales)) RankCustomers
	FROM Sales.Orders
	GROUP BY 
	CustomerID
)t 
WHERE RankCustomers <= 2;
--------------------------------------------------------------
-- 3. Assign unique ID's
-- It helps unique identifier for each rows to help paginating.

-- Task: Assign uniqueID's to the rows of the 'OrdersArchive' table
SELECT 
	ROW_NUMBER() OVER( ORDER BY OrderID, OrderDate) AS UniqueID,
	*
FROM Sales.OrdersArchive;
-- Paginating: Process of breaking down a large chunks of data into smaller. more manageable pieces.

--------------------------------------------------------------
-- 4. Indetifying Duplicates
-- To identify duplicates and remove rows to improve data quality.

-- Identify duplicate rows in the table 'Orders Archive'
-- and return a clean result without any duplicates

SElECT *
FROM
(
	SELECT 
		ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
		*
	FROM Sales.OrdersArchive
)t
WHERE rn = 1
 
--------------------------------------------------------------
-- NTILE(n) window function
-- Divides the rows into a specified number of approximate equal groups or buckets.

SELECT
	OrderID,
	Sales,	
	NTILE(4) OVER (ORDER BY Sales DESC) ThreeBucket,
	NTILE(3) OVER (ORDER BY Sales DESC) ThreeBucket,
	NTILE(2) OVER (ORDER BY Sales DESC) TwoBucket,
	NTILE(1) OVER (ORDER BY Sales DESC) OneBucket
FROM Sales.Orders;

-- USE CASES: 
/* 
For Data Analyst	|	Data Engineer
Data Segmentation	|	ETL Processing and Load Balancing 
** Segmentation: Divides a dataset into distinct subsets based on a certain criteria.
*/

-- TASK: Segment all orders into 3 Categories: High, Medium and Low Sales.
SELECT
	*,
	CASE 
		WHEN Buckets = 1 THEN 'High'
		WHEN Buckets = 2 THEN 'Medium'
		WHEN Buckets = 3 THEN 'Low'
	END AS SalesSegmentation
FROM
(
SELECT 
	OrderID,
	Sales,
	NTILE(3) OVER(ORDER BY Sales DESC) AS Buckets
FROM Sales.Orders
)t

/* ** Load Balancing: Divides a dataset into distinct subsets in order to move one big table
into another table efficiently. 
*/

-- TASK: In order to export the data, divide the orders into 2 groups.
SELECT 
	NTILE(2) OVER(ORDER BY OrderID) AS Buckets,
	*
FROM Sales.Orders;
