USE SalesDB

SELECT *
FROM Sales.Orders

-- FORMATTING AND CASTING
SELECT 
	OrderDate,
	CreationTime,
	FORMAT(CreationTime, 'MM-dd-yyyy') USA_Format,
	FORMAT(CreationTime, 'yyyy-dd-MM') EU_Format,
	FORMAT(CreationTime, 'dd') dd,
	FORMAT(CreationTime, 'ddd') ddd,
	FORMAT(CreationTime, 'dddd') dddd,
	FORMAT(CreationTime, 'MM') MM,
	FORMAT(CreationTime, 'MMM') MMM,
	FORMAT(CreationTime, 'MMM') MMMM
FROM Sales.Orders

-- Task: Show Creation Time using the following format
-- Day Wed Jan Q1 2025 12:34:56 PM

SELECT 
	OrderID,
	CreationTime,
	'Day ' + FORMAT(CreationTime, 'ddd MM') + 
	' Q' + DATENAME(quarter, CreationTime) + ' ' +
	FORMAT(CreationTime, 'yyyy hh:mm:ss tt') AS Custom_Format
FROM Sales.Orders

-- CONVERT()
SELECT
	CONVERT(NVARCHAR, OrderDate) AS OrderDate_string
FROM Sales.Orders

SELECT
	OrderDate,
	CONVERT(DATETIME2, OrderDate, 32) AS OrderDate_DT,
	CONVERT(DATE, OrderDate) AS OrderDate_DT_
FROM Sales.Orders

