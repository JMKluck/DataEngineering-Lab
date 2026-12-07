-- List employees who have both a Master's degree and expertise in "Hadoop."

/*
PSEUDOCODE:

1. Retrieve employee information from employee_dimension.
2. Retrieve education and technical skills information
   from qualificationandskills.
3. Join both tables using employee_id.
4. Filter employees who have a Master's degree.
5. Filter employees whose technical skills include Hadoop.
6. Ensure both conditions are satisfied.
7. Display the employee ID, role, and department
   of the qualifying employees.
*/

DROP TABLE IF EXISTS employee_dimension;

CREATE TABLE employee_dimension (
	employee_id 		INT PRIMARY KEY,
	role 				VARCHAR(50),
	department 			VARCHAR(50),
	experience_years 	INT,
	salary 				INT,
	previousyearsalary 	INT,
location VARCHAR(50)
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


SELECT 
	e.employee_id, 
	e.role, 
	e.department
FROM employee_dimension e
JOIN qualificationandskills q
	ON e.employee_id = q.employee_id
WHERE q.education_level = 'Master''s Degree'
	AND q.technical_skills LIKE '%Hadoop%';