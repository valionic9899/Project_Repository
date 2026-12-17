-- DATA Policies
-- Given Table Orders
WITH Orders AS (
SELECT 1 ID, 'A' AS Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, ' '
)
SELECT 
*
FROM Orders

-- #1. Only use NULLS and Empty strings, but avoid blank spaces
WITH Orders AS (
SELECT 1 ID, 'A' AS Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, ' '
)
SELECT *,
DATALENGTH(TRIM(Category)) AS Category_length2  -- Use trim to remove blank spaces.
FROM Orders

-- #2. Only use NULLS and avoid Empty strings and blank spaces.
WITH Orders AS (
SELECT 1 ID, 'A' AS Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, ' '
)
SELECT *,
TRIM(Category) Policy1, -- Use trim to remove blank spaces.
NULLIF(TRIM(Category), '') Policy2 -- Use trim to remove blank spaces and NULLIF to change to NULL.
FROM Orders;

-- #3. Replace NULLS with 'unknown'.
WITH Orders AS (
SELECT 1 ID, 'A' AS Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, ' '
)
SELECT *,
TRIM(Category) Policy1, -- Use trim to remove blank spaces.
NULLIF(TRIM(Category), '') Policy2, -- Use trim to remove blank spaces and NULLIF to change to NULL.
COALESCE((NULLIF(TRIM(Category), '')), 'Unknown') Policy3 -- Replace NULLS with static data 'unknown'
FROM Orders;