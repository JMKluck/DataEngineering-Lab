-- Write an SQL query to find the average salary of all employees in the 
-- employees_prc table.

-- Table: employees_prc

/*
PSEUDOCODE:

1. Retrieve employee information from employees_prc.
2. Identify the salary column.
3. Calculate the average salary of all employees.
4. Name the calculated column average_salary.
5. Display the average salary.
*/

-- ColumnName Datatype
-- 	employeeid 			INT
-- 	name 				VARCHAR
-- 	age 				INT
-- 	salary 				DECIMAL
-- 	previousyearsalary 	DECIMAL
-- 	department 			VARCHAR

DROP TABLE IF EXISTS employees_prc;

CREATE TABLE employees_prc (
	employeeid INT PRIMARY KEY,
	name VARCHAR(50),
	age INT,
	salary DECIMAL(10, 2),
	previousyearsalary DECIMAL(10, 2),
	department VARCHAR(50)
);

INSERT INTO employees_prc (employeeid, name, age, salary, previousyearsalary, department) VALUES
(1, 'John', 33, 50000.00, 46000.00, 'IT'),
(2, 'Alice', 27, 55000.00, 51000.00, 'Sales'),
(3, 'Bob', 36, 60000.00, 56500.00, 'IT'),
(4, 'Cathy', 24, 52000.00, 47800.00, 'Sales'),
(5, 'David', 31, 58000.00, 51300.00, 'Sales');

SELECT ROUND(AVG(salary), 2) AS average_salary
FROM employees_prc;