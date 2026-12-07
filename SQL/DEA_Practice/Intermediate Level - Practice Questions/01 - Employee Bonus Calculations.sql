-- Calculate and display 5% bonus amount for employees who have generated more than $75000 
-- in revenue. Round the bonus to 2 decimals.

/*
PSEUDOCODE:
1. Retrieve employee information from employee_dimension.
2. Retrieve revenue information from employee_performance_fact.
3. Join both tables using employee_id.
4. Filter employees with revenue greater than $75,000.
5. Calculate 5% of each qualifying employee's salary.
6. Round the bonus to two decimal places.
7. Name the calculated column bonus.
8. Display employee ID, role, salary, revenue, and bonus.
*/

DROP TABLE IF EXISTS employee_dimension;

CREATE TABLE employee_dimension (
	employee_id 		INT PRIMARY KEY,
	role 				VARCHAR(50),
	department 			VARCHAR(50),
	experience_years 	INT,
	salary 				INT,
	previousyearsalary 	INT,
	location 			VARCHAR(50)
);

INSERT INTO employee_dimension (employee_id, role, department, experience_years, salary, previousyearsalary, location) VALUES
(1, 'Data Engineer', 'Engineering', 3, 75000, 70000, 'New York'),
(2, 'Data Engineer', 'Engineering', 5, 85000, 79000, 'San Francisco'),
(3, 'Data Engineer', 'Engineering', 2, 60000, 53500, 'Boston'),
(4, 'Data Engineer', 'Engineering', 4, 78000, 71000, 'Los Angeles'),
(5, 'Data Engineer', 'Engineering', 6, 90000, 85700, 'Chicago'),
(6, 'Data Analyst', 'Analytics', 2, 55000, 48500, 'New York'),
(7, 'Data Analyst', 'Analytics', 3, 60000, 57300, 'Chicago'),
(8, 'Data Analyst', 'Analytics', 1, 50000, 42800, 'Los Angeles'),
(9, 'Data Analyst', 'Analytics', 4, 65000, 58700, 'Boston'),
(10, 'Data Analyst', 'Analytics', 2, 58000, 51200, 'San Francisco'),
(11, 'Data Scientist', 'Data Science', 5, 100000, 95600, 'New York'),
(12, 'Data Scientist', 'Data Science', 6, 110000, 98400, 'San Francisco'),
(13, 'Data Scientist', 'Data Science', 4, 95000, 87300, 'Chicago'),
(14, 'Data Scientist', 'Data Science', 7, 120000, 104600, 'Los Angeles'),
(15, 'Data Scientist', 'Data Science', 3, 90000, 82900, 'Boston'),
(16, 'Data Engineer', 'Engineering', 4, 72000, 67800, 'New York'),
(17, 'Data Engineer', 'Engineering', 3, 65000, 57100, 'Chicago'),
(18, 'Data Analyst', 'Analytics', 2, 54000, 49400, 'Los Angeles'),
(19, 'Data Analyst', 'Analytics', 1, 48000, 40600, 'San Francisco'),
(20, 'Data Scientist', 'Data Science', 8, 130000, 111200, 'New York');

-- Table: employee_performance_fact

DROP TABLE IF EXISTS employee_performance_fact;

CREATE TABLE employee_performance_fact (
employee_id INT,
month VARCHAR(20),
year INT,
projects_completed INT,
hours_worked INT,
revenue_generated INT
);

INSERT INTO employee_performance_fact (employee_id, month, year, projects_completed, hours_worked, revenue_generated) VALUES
(1, 'January', 2023, 5, 160, 75000),
(2, 'January', 2023, 6, 180, 85000),
(3, 'January', 2023, 3, 100, 60000),
(4, 'January', 2023, 4, 140, 78000),
(5, 'January', 2023, 7, 200, 90000),
(6, 'January', 2023, 3, 120, 55000),
(7, 'January', 2023, 4, 140, 60000),
(8, 'January', 2023, 2, 80, 50000),
(9, 'January', 2023, 5, 160, 65000),
(10, 'January', 2023, 4, 130, 58000),
(11, 'January', 2023, 6, 180, 100000),
(12, 'January', 2023, 7, 210, 110000),
(13, 'January', 2023, 5, 160, 95000),
(14, 'January', 2023, 8, 240, 120000),
(15, 'January', 2023, 4, 140, 90000),
(16, 'January', 2023, 5, 160, 72000),
(17, 'January', 2023, 4, 140, 65000),
(18, 'January', 2023, 3, 100, 54000),
(19, 'January', 2023, 2, 80, 48000),
(20, 'January', 2023, 9, 270, 130000);


SELECT 
	e.employee_id,
	e.role,
	e.salary,
	f.revenue_generated,
	ROUND(e.salary * .05, 2) as Bonus
FROM employee_dimension e
JOIN employee_performance_fact f
ON e.employee_id = f.employee_id
WHERE f.revenue_generated > 75000;









-- SELECT 
-- 		e.employee_id, 
-- 		e.role, 
-- 		e.salary,
--  	ROUND(e.salary * 0.05, 2) AS bonus
-- FROM employee_dimension e
-- JOIN employee_performance_fact f
-- ON e.employee_id = f.employee_id
-- WHERE f.revenue_generated > 75000;


-- SELECT *
-- FROM employee_performance_fact

-- SELECT *
-- FROM employee_dimension