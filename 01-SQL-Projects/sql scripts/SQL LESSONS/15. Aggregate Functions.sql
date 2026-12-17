-- Aggregate functions

-- Find the total number of the orders
SELECT 
	COUNT(*) AS total_number_of_orders,
	SUM(Sales) AS Total_sales,
	AVG(Sales) AS avg_sales,
	MAX(Sales) AS Highest_sales,
	MIN(Sales) AS Lowest_sales
FROM Sales.Orders;

-- Find the total number of the orders
SELECT 
	CustomerID,
	COUNT(*) AS total_number_of_orders,
	SUM(Sales) AS Total_sales,
	AVG(Sales) AS avg_sales,
	MAX(Sales) AS Highest_sales,
	MIN(Sales) AS Lowest_sales
FROM Sales.Orders
GROUP BY CustomerID;

-- Analyze the scores in customers table
SELECT 
	Country,
	SUM(Score) AS Sum_Score
FROM Sales.Customers
GROUP BY Country