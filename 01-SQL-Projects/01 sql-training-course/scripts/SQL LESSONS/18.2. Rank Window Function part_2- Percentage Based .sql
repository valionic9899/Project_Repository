/*
PERCENTAGE RANKING */

-- 1. CUME DIST()
-- Cumulative Distribution calculates
-- the distribution of data points within a window
-- 
SELECT 
	OrderID,
	Sales,
	CUME_DIST() OVER(ORDER BY Sales) PctDist
FROM Sales.Orders;

-- 1. PERCENT_RANK()
-- Percentage Rank calculates the relative position of each row.
-- 
SELECT 
	OrderID,
	Sales,
	PERCENT_RANK() OVER(ORDER BY Sales) PctgDist
FROM Sales.Orders;

-- TASK: Find the Products that falls the Highest 40% of the Prices:
-- CUME_DIST() 
SELECT
	*,
	CONCAT(PercentagePrice * 100, '%') PercenageRank
FROM
(
	SELECT 
		Product,
		Price,
		CUME_DIST() OVER (ORDER BY Price DESC) PercentagePrice
	FROM Sales.Products
)t
WHERE PercentagePrice <= 0.4;

-- PERCENTAGE_RANK() 
SELECT
	*,
	CONCAT(PercentagePrice * 100, '%') PercenageRank
FROM
(
	SELECT 
		Product,
		Price,
		PERCENT_RANK() OVER (ORDER BY Price DESC) PercentagePrice
	FROM Sales.Products
)t
WHERE PercentagePrice <= 0.4;
