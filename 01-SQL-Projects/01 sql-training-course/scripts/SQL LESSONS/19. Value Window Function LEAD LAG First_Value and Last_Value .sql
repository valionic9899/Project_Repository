-- SQL VALUE FUNCTIONS
-- LEAD(), LAG(), FIRST_VALUE(), LAST_VALUE()

/* LEAD() - Access a value from the next row within a window.
   LAG() - Access a value from the previous row within a window.
   FIRST_VALUE() - Access a value from the First row within a window
   LAST_VALUE() - Access a value from the last row within a window

USE CASES: Time Series Analysis
1. Month-over-month performance analysis
2. Year-over-year performance analysis
3. Customer Retention Analysis

TASK: Analyze the month-over-month (MoM) performance 
by finding the percentage change in sales between the 
current and previous month. */

SELECT 
	*,
	CurrentMonthSales - PreviousMonth AS MoMchange,
	ROUND(CAST((CurrentMonthSales - PreviousMonth) AS FLOAT)/  PreviousMonth * 100 , 1) MoMPercentage
FROM
(
	SELECT 
		MONTH(OrderDate) OrderMonth,
		SUM(sales) CurrentMonthSales,
		LAG(SUM(sales)) OVER(ORDER BY MONTH(OrderDate)) PreviousMonth
	FROM Sales.Orders
	GROUP BY 
		MONTH(OrderDate)
)t

/* 3. Customer Retention Analysis:
TASK: Measure customer's behavior and loyalty to 
help businesses build strong relationships with customers. */

SELECT
	CustomerID,
	AVG(DaysUntilNextOrder) AvgDays,
	RANK() OVER(ORDER BY COALESCE(AVG(DaysUntilNextOrder), 9999)) CustomerRankAvg
FROM
(
	SELECT
		OrderID,
		CustomerID,
		OrderDate AS CurrentOrder,
		LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) NextOrder,
		DATEDIFF(DAY, OrderDate, LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) DaysUntilNextOrder
	FROM Sales.Orders
)t
GROUP BY
	CustomerID


-- 4. MIN/MAX Analysis using FIRST_VALUE/LAST_VALUE
-- TASK: Find the lowest and Highest Sales for Each product:
SELECT 
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) LowestSales,
	LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales
	ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) HighesSales
FROM Sales.Orders
---- Another solution
SELECT 
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) LowestSales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC) HighesSales2
FROM Sales.Orders
--- Another solution
SELECT 
	OrderID,
	ProductID,
	Sales,
	MIN(Sales) OVER(PARTITION BY ProductID) LowestSales3,
	MAX(Sales) OVER(PARTITION BY ProductID) HighesSales3
FROM Sales.Orders

-- Find the difference in sales between the current and the lowest sales
SELECT 
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) LowestSales,
--	LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales
--	ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) HighestSales,
	Sales - FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) AS SalesDifference
FROM Sales.Orders

