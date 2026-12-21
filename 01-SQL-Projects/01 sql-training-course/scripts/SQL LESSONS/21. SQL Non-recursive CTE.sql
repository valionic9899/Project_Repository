-- Step 1: Find the total sales per customer
-- Basic CTE
WITH CTE_Total_sales AS
(
SELECT 
	CustomerID,
	SUM(Sales) TotalSales
FROM Sales.Orders
GROUP BY CustomerID
)
--Step 2: multiple CTE: Find the last order date for each customer (Standalon CTE)
, CTE_Last_Order AS
(
SELECT
CustomerID,
MAX(OrderDate) AS LastOrder
FROM Sales.Orders
GROUP BY CustomerID
)
--Step 3: Nested CTE (dependent cte) Rank the customer based on their total Sales
, CTE_Customer_Rank AS
(
SELECT 
CustomerID,
TotalSales,
RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
FROM CTE_Total_sales
)
-- Step 4: Segment customers based on their total Sales.
, CTE_Customer_Segments AS
(
SELECT 
CustomerID,
CASE	WHEN TotalSales > 100 THEN 'High'
		WHEN TotalSales > 80 THEN 'Medium'
		ELSE 'Low'
END AS CustomerSegments
FROM CTE_Total_sales
)
-- Main query
SELECT
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.Totalsales,
	clo.LastOrder,
	ccr.CustomerRank,
	ccs.CustomerSegments
FROM Sales.Customers c
LEFT JOiN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order clo
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Rank ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN  CTE_Customer_Segments ccs
ON ccs.CustomerID = c.CustomerID