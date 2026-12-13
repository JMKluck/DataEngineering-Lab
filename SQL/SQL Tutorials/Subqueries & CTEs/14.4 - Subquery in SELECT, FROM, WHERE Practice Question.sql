-- Upload the employees table into PostgreSQL and write a query to retrieve 
-- employees who have a salary greater than the average salary across all employees. 
-- Display employee_id, first_name, last_name, and salary.

DROP TABLE IF EXISTS employees;

-- Table Name: employees
CREATE TABLE employees (
	employee_id INT PRIMARY KEY,
	first_name 	VARCHAR(50),
	last_name 	VARCHAR(50),
	department 	VARCHAR(50),
	salary 		DECIMAL(10,2),
	manager_id 	INT

);

-- Constraints:
--     The employees table contains valid data.

-- Sample Input:
INSERT INTO employees VALUES
(1,'John','Doe','Sales',65000,3),
(2,'Jane','Smith','Finance',75000,4),
(3,'Mike','Johnson','Sales',80000,5),
(4,'Emily','Davis','IT',70000,5),
(5,'Robert','Brown','HR',90000,NULL);

SELECT 
	employee_id, 
	first_name, 
	last_name, salary
FROM employees
WHERE salary > 
	(SELECT AVG(salary) FROM employees);
