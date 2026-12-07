-- Write an SQL query to identify the employee with the highest salary in 
-- the employees_prc table, but only if their salary is above the average 
-- salary of all employees.

/*
PSEUDOCODE:

1. Retrieve employee information from employees_prc.
2. Identify the employeeid, name, and salary columns.
3. Calculate the average salary of all employees.
4. Determine the highest salary among all employees.
5. Identify the employee whose salary equals
   the highest salary.
6. Verify that the employee's salary is greater
   than the average salary.
7. Display the qualifying employee's information.
*/

DROP TABLE IF EXISTS employees_prc;

CREATE TABLE employees_prc (
	employeeid 			INT PRIMARY KEY,
	name 				VARCHAR(50),
	age 				INT,
	salary 				DECIMAL(10, 2),
	previousyearsalary 	DECIMAL(10, 2),
	department 			VARCHAR(50)
);

INSERT INTO employees_prc (
	employeeid, 
	name, 
	age, 
	salary, 
	previousyearsalary, 
	department) VALUES
(1, 'John', 33, 50000.00, 46000.00, 'IT'),
(2, 'Alice', 27, 55000.00, 51000.00, 'Sales'),
(3, 'Bob', 36, 60000.00, 56500.00, 'IT'),
(4, 'Cathy', 24, 52000.00, 47800.00, 'Sales'),
(5, 'David', 31, 58000.00, 51300.00, 'Sales');

-- Write an SQL query to identify the employee with the highest salary 
-- in the employees_prc table, but only if their salary is above the average salary 
-- of all employees.
SELECT 	
	employeeid
	, name
	, salary
FROM employees_prc
WHERE salary = (SELECT MAX(salary) FROM employees_prc)
AND salary > (SELECT AVG(salary) FROM employees_prc);
