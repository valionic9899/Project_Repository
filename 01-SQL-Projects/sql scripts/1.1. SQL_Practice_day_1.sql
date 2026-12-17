USE BatteryCo_1
-- #1 check available tables:
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- inspect the columns of a table 
EXEC sp_help 'dbo.customers';
EXEC sp_help 'dbo.departments';
EXEC sp_help 'dbo.employees';
EXEC sp_help 'dbo.inventory';
EXEC sp_help 'dbo.orders';
EXEC sp_help 'dbo.states';
EXEC sp_help 'dbo.vendors';

/* The HR manager wants to identify employees whose 
salaries are higher than their respective department's average salary. */

/* SELECT 
	e.emp_id,
	e.firstname,
	e.lastname, 
	e.salary,
	d.dept_name,
	AVG(e.salary) OVER () AS avg_salary
FROM employees as e
LEFT JOIN departments as d
ON e.dept_id = d.dept_id
WHERE e.salary > (
	SELECT AVG(salary)
	FROM employees
	
)
ORDER BY salary DESC;
*/

-- Three different approaches:
/* Approach	SQL technique	Main concept
1	Correlated subquery	Calculate average for each employee's department
2	CTE + GROUP BY + JOIN	Calculate department averages separately
3	Window function	Calculate averages using PARTITION BY */

-- Corrected approach
WITH EmployeeSalary AS
(
    SELECT
        e.emp_id,
        e.firstname,
        e.lastname,
        e.salary,
        e.dept_id,
        d.dept_name,
        AVG(e.salary) OVER
        (
            PARTITION BY e.dept_id
        ) AS avg_dept_salary
    FROM employees AS e
    INNER JOIN departments AS d
        ON e.dept_id = d.dept_id
)

SELECT
    emp_id,
    firstname,
    lastname,
    dept_name,
    salary,
    avg_dept_salary
FROM EmployeeSalary
WHERE salary > avg_dept_salary
ORDER BY dept_name, salary DESC;

-- Find the highest-paid employee in each department

WITH RankedSalaries AS (
    SELECT
        e.emp_id,
        e.firstname,
        e.lastname,
        e.salary,
        e.dept_id,
        d.dept_name,
        DENSE_RANK() OVER (
            PARTITION BY e.dept_id
            ORDER BY e.salary DESC
        ) AS salary_rank
    FROM employees AS e
    INNER JOIN departments AS d
        ON e.dept_id = d.dept_id
)
SELECT
    emp_id,
    firstname,
    lastname,
    dept_name,
    salary
FROM RankedSalaries
WHERE salary_rank = 1
ORDER BY dept_name;