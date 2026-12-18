/*  Task 1 — Clean customer data
Difficulty: Beginner

Goal: Prepare a clean customer extract for an ETL staging pipeline. 
Write a T-SQL query against customers that returns
- cust_id
- fname with leading and trailing spaces removed
- lname with leading and trailing spaces removed
- city standardized to uppercase and trimmed
- state_id
- zip
*/

SELECT 
	cust_id,
	TRIM(fname) clean_fname,
	TRIM(lname) clean_lname,
	Upper(TRIM(city)) clean_city,
	state_id,
	zip
FROM dbo.Customers 
ORDER BY cust_id; 
/*- TRIM() requires SQL Server 2017 or later.
- TRIM() preserves NULL values. Your three transformed source columns are NOT NULL, so this is safe.
- Your script defines customers in lowercase. Using dbo.customers matches the script and avoids casing issues on case-sensitive databases. */

/*___________________________________________________________________________
Task 2 — Data Quality Validation
Difficulty: Beginner
Goal: Identify invalid inventory records before loading a reporting table. */

SELECT 
	stock_id,
	description,
	unit_price,
	cust_price,
	qty_in_stock
FROM dbo.inventory
WHERE	unit_price <= 0 OR
		cust_price < unit_price OR
		qty_in_stock < 0
ORDER BY stock_id ASC

-- All three validation columns are NOT NULL, so our conditions cover the specified rules.

/*_____________________________________________________________________
 Task 3 — Detect Duplicate Customers
Goal: Identify potential duplicate customer records before staging. */

SELECT 
	TRIM(fname) fname,
	TRIM(lname) lname,
	TRIM(city) city,
	state_id,
	COUNT(*) duplicate_count
FROM dbo.customers
GROUP BY 
	TRIM(fname),
	TRIM(lname),
	TRIM(city),
	state_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC

/* Note — Case sensitivity depends on our database collation. 
Our query handles spaces but may treat uppercase and lowercase names differently 
depending on configuration. */

/* ______________________________________________________________________________
Task 4 — Handle NULL values
Difficulty: Beginner
Goal: Prepare order notes for an ETL staging extract.

Using dbo.orders, return
- order_id
- cust_id
- order_date
- note as clean_note

Requirements
- Remove leading and trailing spaces from note.
- Replace NULL or empty notes with 'No note provided'.
- Preserve every order.
- Sort by order_id ascending.
- Avoid SELECT *. */

SELECT  
	order_id,
	cust_id,
	order_date,
	COALESCE(NULLIF(TRIM(note), ''), 'No note provided') AS clean_note
FROM dbo.orders
ORDER BY order_id;

/* ____________________________________________________________________________

Task 5 — Date Transformation
Difficulty: Beginner
Goal: Prepare daily order data for reporting.

Using dbo.orders, return
- order_id
- cust_id
- order_date converted to the date data type, named order_day
- Order year, named order_year
- Order month, named order_month
Requirements
- Include orders from 2024 only.
- Sort by order_date ascending.
- Avoid SELECT *.
- Use a date filter that can benefit from an index on order_date. */

SELECT  
	order_id,
	cust_id,
	CAST(order_date AS DATE) AS order_day,
	YEAR(order_date) AS order_year,
	MONTH(order_date) AS order_month
FROM dbo.orders
WHERE order_date >= '2024/01/01' AND 
order_date < '2025/01/01'
ORDER BY order_date;

SELECT * FROM dbo.orders