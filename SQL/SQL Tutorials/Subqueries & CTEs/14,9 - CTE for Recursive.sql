-- Question:
-- 	Upload the employees table into PostgreSQL and write a query using a 
-- 	Recursive CTE to display the employee hierarchy starting from the top 
-- 	manager (manager_id IS NULL).

DROP TABLE IF EXISTS employees;

-- Table Name: employees
CREATE TABLE employees (
	employee_id 	INT,
	employee_name 	VARCHAR(100),
	manager_id 		INT
);

INSERT INTO employees VALUES
(1, 'John Doe', NULL),
(2, 'Jane Smith', 1),
(3, 'Mike Johnson', 1),
(4, 'Emily Davis', 2),
(5, 'Robert Brown', 2); 

-- Sample Output:

-- employee_id    employee_name    manager_id 	   hierarchy_level
-- 	1  			John Doe		NULL				1
-- 	2			Jane Smith		1					2
-- 	3			Mike Johnson	1					2
-- 	4			Emily Davis		2					3
-- 	5			Robert Brown 	2 					3

-- PostgreSQL Solution for Recursive CTE:

WITH RECURSIVE employee_hierarchy AS (
	SELECT
		employee_id,
		employee_name,
		manager_id,
		1 AS hierarchy_level
	FROM employees
	WHERE manager_id IS NULL
	UNION ALL

SELECT
	e.employee_id,
	e.employee_name,
	e.manager_id,
	eh.hierarchy_level + 1
FROM employees e
INNER JOIN employee_hierarchy eh
	ON e.manager_id = eh.employee_id
)

SELECT *
FROM employee_hierarchy; 

-- Note:  	WITH RECURSIVE allows the query to reference itself and is commonly 
-- 			used for hierarchical or parent-child data such as employee-manager 
-- 			relationships, folders, or category trees. 