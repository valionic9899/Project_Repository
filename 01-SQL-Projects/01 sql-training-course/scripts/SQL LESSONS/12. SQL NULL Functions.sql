-- NULLS

-- ISNULL AND COALESCE
-- Find the Average scores of the customers, but handle NULLS first
SELECT 
	CustomerID,
	Score,
	AVG(Score) OVER() AvgScores,
	AVG(COALESCE(Score, 0)) OVER() AvgScores2
FROM Sales.Customers;

-- Use case: Handling the NULLS
/* Display the full name of the Customers in a single field
by merging their first and last names and add 10 bonus points
to each customers' score. */
SELECT  
	FirstName,
	LastName,
	Score,
	COALESCE(LastName, '') AS LastName2,
	FirstName + ' ' + COALESCE(LastName, '') AS FullName,
	COALESCE(Score, 0) + 10 AS AdjScore
FROM Sales.Customers;

-- Use case: Handling the NULLS before Joining Tables
/* Sample Code
SELECT
	a.year, 
	a.type,
	a.orders,
	b.sales
FROM Table1.a
JOIN Table2.a
ON a.year = b.year
AND ISNULL(a.type, '') = ISNULL(b.type, '');
*/
-- Use case: Handling the NULLS before Sorting the Data
SELECT
	CustomerID,
	Score
/*	CASE WHEN Score IS NULL 
	THEN 1 ELSE 0
	END AS Flag */
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score;

-- Use Case
-- Find the Sales price for each order by dividing sales by quantity
SELECT 
	ProductID,
	Quantity,
	Sales,
	Sales / NULLIF(Quantity, 0) AS Total_Price
FROM Sales.Orders;

-- IS NULL and IS NOT NULL
SELECT *
FROM Sales.Customers
WHERE Score IS NULL;
-- IS NULL and IS NOT NULL
SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL;


