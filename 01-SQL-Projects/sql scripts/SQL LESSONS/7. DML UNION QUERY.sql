-- SET OPERATORS
-- #1 UNION
SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT 
FirstName,
LastName
FROM Sales.Employees;

-- UNION ALL
SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION ALL

SELECT 
FirstName,
LastName
FROM Sales.Employees;

-- EXCEPT OR MINUS
-- Pay attention to the order of the TABLE
SELECT 
FirstName,
LastName
FROM Sales.Customers

EXCEPT

SELECT 
FirstName,
LastName
FROM Sales.Employees;

-- INTERSECT
SELECT 
FirstName,
LastName
FROM Sales.Customers

INTERSECT

SELECT 
FirstName,
LastName
FROM Sales.Employees;

SELECT *
FROM Sales.OrdersArchive