-- Aggregate window function

-- #1. COUNT()
/* Use cases: 
		1. Data quality checks: Null check
		2. Data quality checks: Duplicates check
		3. Overall analysis
		4. Category analysis */

/* Find the total number of Customers
Find the total number of scores for the customers 
Additionally provide All customers Details */

SELECT 
	*,
	COUNT(Score) Over() Total_score,
	COUNT(*) OVeR() Total_score1,
	COUNT(Country) OVER() TotalCountry
FROM Sales.Customers

/* #2 SUM() WINDOW FUNCTION
	Use cases: 
			1. Overall analysis: Quick summary or snapshots of the
			entire dataset.
			2. Total per groups: Group-wise analysis to understand 
			patterns within different categories.
			3. Part-to-whole: Shows the contribution of each datapoint
			to the overall dataset.
			
			*/

-- Find the total sales across all orders
-- And the total sales for each product
-- Additionally provide details such order Id, order date
SELECT
	OrderID,
	OrderDate,
	Sales,
	ProductID,
	SUM(Sales) OVER() SalesByOrderID,
	SUM(Sales) OVER(PARTITION BY ProductID) SalesByProductID
FROM Sales.Orders;

-- Find the percentage contribution of each product's 
-- sales to the total sales.
SELECT
	OrderID,
	ProductID,
	Sales,
	SUM(Sales) OVER() TotalSales,
	ROUND((CAST(Sales AS FLOAT)/ SUM(Sales) OVER () * 100),2) PercentageTotal
FROM Sales.Orders;

-- AVERAGE Window function

-- Find the average sales across all orders
-- And Find the average sales for each product
-- Additionally provide details such order Id, order date

SELECT
	OrderID,
	OrderDate,
	Sales,
	ProductID,
	AVG(Sales) OVER(PARTITION BY ProductID)
FROM Sales.Orders;

-- TASK: Find the average scores of customers
-- Additionally provide details such CustomerID and LastName

SELECT 
	CustomerID,
	LastName,
	Score,
	COALESCE(Score, 0) NewScore,
	AVG(Score) OVER() AvgScore,
	AVG(COALESCE(Score, 0)) OVER() AvgScore
FROM Sales.Customers;

-- Find all orders where sales are higher than the average sales across all orders
SELECT *
FROM
(
SELECT 
	OrderID,
	ProductID,
	Sales,
	AVG(Sales) OVER() AvgSales
FROM Sales.Orders
)t 
WHERE Sales > AvgSales;

-- MIN()/MAX()
-- Find the highest and lowest sales of all orders
-- Find the highest and lowest sales for each product
-- Additionally provide details such order Id, order date

SELECT
	OrderID,
	ProductID,
	Sales,
	OrderDate,
	MIN(Sales) OVER() MinSales,
	MAX(Sales) OVER() MaxSales,
	MIN(Sales) OVER(PARTITION BY ProductID) MinSalesByProduct,
	MAX(Sales) OVER(PARTITION BY ProductID) MaxSalesByProduct
FROM Sales.Orders;

-- Show the employees who have the highest salaries
SELECT
*
FROM (
	SELECT 
		*,
		MAX(Salary) OVER() HighestSalary
	FROM Sales.Employees
	)t
WHERE Salary = HighestSalary;

-- Find the deviation of each sales from the minimum and maximum sales amounts
SELECT
	OrderID,
	ProductID,
	Sales,
	OrderDate,
	MIN(Sales) OVER() MinSales,
	MAX(Sales) OVER() MaxSales,
	Sales - MIN(Sales) OVER(PARTITION BY ProductID) MinDeviation,
	MAX(Sales) OVER() - Sales MaxDeviation
FROM Sales.Orders;

-- USE CASE: Running TOtal and Rolling Total
-- Tracking current Sales with target sales
--Running Total
SELECT
	OrderID,
	ProductID,
	Sales,
	OrderDate,
	SUM(Sales) OVER(ORDER BY Month(OrderDate)
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) RunningTotal
FROM Sales.Orders;
-- Rolling Total
SELECT
	OrderID,
	ProductID,
	Sales,
	OrderDate,
	SUM(Sales) OVER(ORDER BY Month(OrderDate)
	ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) RollingTotal
FROM Sales.Orders;

--Moving Average
-- Calculate moving average of sales for each product over time
-- Calculate moving average of sales for each product over time, including only the next order
SELECT
	OrderID,
	ProductID,
	Sales,
	OrderDate,
	AVG(Sales) OVER(PARTITION BY ProductID) AvgByProduct,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate) MovingAvg,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate
	ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) RollingAvg
FROM Sales.Orders;