-- CASE WHEN STATEMENT

SELECT 
	ProductID,
	Sales,
	CASE 
		WHEN Sales > 50 THEN 'High'
		ELSE 'Low'
	END AS Assessment
FROM Sales.Orders;

SELECT *
From Sales.Orders

-- USE CASE #1
-- Categorizing Data
/* TASK: Generate a report showing the total sales for each category:
High: If the sales higher than 50
Medium: If the sales between 20 and 50
Low: If the sales equal or lower than 20
Sort the result from lowest to highest.*/ 
SELECT 
	Category,
	SUM(Sales) AS TotalSales
FROM 
(
SELECT 
	OrderID,
	Sales,
	CASE 
		WHEN Sales > 50 THEN 'High'
		WHEN Sales > 20 THEN 'Medium'
		ELSE 'Low'
	END AS Category
FROM Sales.Orders
)t
GROUP BY Category 
ORDER BY TotalSales DESC


--TASK: Retrieve employee details with gender displayed as full text
SELECT 
	EmployeeID,
	Gender,
	CASE
		WHEN Gender = 'M' THEN 'Male'
		WHEN Gender = 'F' THEN 'Female'
		ELSE 'Not a Gender'
	END AS Sex		
FROM Sales.Employees

--TASK: Retrieve customer details with abbreviated country code
-- Full format
SELECT 
	CustomerID,
	Country,
	CASE
		WHEN Country = 'Germany' THEN 'GE'
		WHEN Country = 'USA' THEN 'US'
		ELSE NULL
	END AS CountryCode
FROM Sales.Customers;

--Quick Format
SELECT 
	CustomerID,
	Country,
	CASE Country	
		WHEN 'Germany'	THEN 'GE'
		WHEN 'USA'		THEN 'US'
		ELSE NULL
	END AS CountryCode
FROM Sales.Customers;
-- USE CASE # 2
-- Handling NULLs
-- Find the average scores of customers and treat Nulls as O
-- And provide additional details such as CustomerID and LastName
SELECT 
	CustomerID,
	LastName,
	Score,
	CASE 
		WHEN Score IS NULL THEN 0
		ELSE Score
	END AS Score_Clean,
	AVG(Score) OVER() AverageScore
FROM Sales.Customers;

-- USE CASE #3
-- Condition Aggregation
-- Count how many times each customer has made an order with sales greater than 30.
SELECT 
--	OrderID, (Cannot Include because it is not contained in either aggregate function or group by)
	CustomerID,
--	Sales, (Cannot Include because it is not contained in either aggregate function or group by)
	--Step 1: Flag 1 if the sales that are greater than 30, else 0.
	--Step 2: Summarize the binary flag
	SUM(CASE
		WHEN Sales > 30 THEN '1'
		ELSE 0
	END) AS Total_orders
FROM Sales.Orders
GROUP BY CustomerID;

