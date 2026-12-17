-- DATE OPERATORs

-- 1. DATEADD() frunction
SELECT 
	OrderID,
	OrderDate,
	DATEADD( YEAR, 2, OrderDate) AS Expiry_date,
	DATEADD( MONTH, 4, OrderDate) AS Best_before,
	DATEADD( DAY, -2, OrderDate) AS Mfg_Date
FROM Sales.Orders;

-- DATEDIFF()
SELECT
	EmployeeID,
	BirthDate,
	DATEDIFF(Year, BirthDate, GETDATE()) AS AGE
FROM Sales.Employees;
-- Another Example
SELECT 
	OrderID,
	OrderDate,
	ShipDate,
	DATEDIFF(Day, OrderDate, ShipDate) AS Shipped
FROM Sales.Orders;
-- Task: Find the monthly average Shipping duration in days
SELECT 
	MONTH(OrderDate) AS Monthly_Order,
	AVG(DATEDIFF(day, OrderDate, ShipDate)) AS Avg_ShipDay
FROM Sales.Orders
GROUP BY MONTH(OrderDate);

-- Time Gap analysis
-- Find the number of days between each order and the previous order
SELECT 
	CustomerID,
	OrderDate AS CurrentOrderDate,
	LAG(OrderDate) OVER (ORDER BY OrderDate) AS PreviousOrderDate,
	DATEDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) AS NumberOfDays
FROM Sales.Orders;

-- ISDATE()
SELECT 
	CAST(ISDATE('2025') AS INT) DateCheck1
FROM Sales.Orders
