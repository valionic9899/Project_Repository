USE MyDatabase
GO

-- Select query
SELECT *
FROM customers;

-- WHERE clause
SELECT *
FROM customers
WHERE score != 0;

-- ORDER BY clause
SELECT *
FROM customers
WHERE country = 'Germany'
ORDER BY DESC;

-- ODER BY clause
SELECT *
FROM customers
ORDER BY score DESC;

-- ORDER BY clause
SELECT *
FROM customers
ORDER BY score ASC;


-- NESTED ORDER BY clause
SELECT *
FROM customers
ORDER BY country ASC,
score  ASC;

-- GROUP BY
SELECT country as Country_Name,
SUM(score) AS Total_score
FROM customers
GROUP BY country;

-- GROUP BY
SELECT country as Country_Name,
SUM(score) AS Total_score,
COUNT(id) AS Total_Customers
FROM customers
GROUP BY country;

-- HAVING clause
SELECT country, SUM(score)
FROM customers
GROUP BY country
HAVING sum(score) > 600;


-- HAVING + WHERE clause
SELECT country, SUM(score)
FROM customers
WHERE score > 400
GROUP BY country
HAVING sum(score) > 600;

-- DISTINCT Clause
SELECT DISTINCT country
FROM customers;

