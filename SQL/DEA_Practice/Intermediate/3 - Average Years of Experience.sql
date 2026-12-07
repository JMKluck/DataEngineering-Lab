-- Calculate the average experience (in years) of data scientists who have expertise 
-- in "TensorFlow"

/*
PSEUDOCODE:
1. Retrieve employee information from employee_dimension.
2. Retrieve technical skills from qualificationandskills.
3. Join both tables using employee_id.
4. Filter employees whose role is Data Scientist.
5. Filter employees who have expertise in TensorFlow.
6. Calculate the average years of experience
   for all qualifying employees.
7. Round the average experience to two decimal places.
8. Name the calculated column avg_experience.
9. Display the average years of experience.
*/

DROP TABLE IF EXISTS qualificationandskills;
DROP TABLE IF EXISTS employee_dimension;

CREATE TABLE qualificationandskills (
	employee_id 		INT PRIMARY KEY,
	education_level 	VARCHAR(50),
	graduation_year 	INT,
	field_of_study 		VARCHAR(100),
	technical_skills 	VARCHAR(200)
);

INSERT INTO qualificationandskills (employee_id, education_level, graduation_year, field_of_study, technical_skills) VALUES
(1, 'Bachelor''s Degree', 2018, 'Computer Science', 'Java, SQL, Python'),
(2, 'Master''s Degree', 2017, 'Data Engineering', 'SQL, Spark, Hadoop'),
(3, 'Bachelor''s Degree', 2019, 'Computer Science', 'Python, R, Machine Learning'),
(4, 'Bachelor''s Degree', 2020, 'Computer Engineering', 'Java, C++, SQL'),
(5, 'Master''s Degree', 2016, 'Data Science', 'Python, R, TensorFlow, Tableau'),
(6, 'Bachelor''s Degree', 2018, 'Data Analytics', 'SQL, Excel, Python'),
(7, 'Master''s Degree', 2017, 'Data Analytics', 'SQL, Excel, R, Power BI'),
(8, 'Bachelor''s Degree', 2020, 'Statistics', 'R, Python, SAS'),
(9, 'Bachelor''s Degree', 2019, 'Statistics', 'Python, R, Excel'),
(10, 'Master''s Degree', 2016, 'Machine Learning', 'Python, R, TensorFlow'),
(11, 'Ph.D.', 2015, 'Machine Learning', 'Python, R, TensorFlow'),
(12, 'Ph.D.', 2014, 'Deep Learning', 'Python, TensorFlow, Keras'),
(13, 'Master''s Degree', 2017, 'Deep Learning', 'Python, TensorFlow, Keras'),
(14, 'Ph.D.', 2013, 'Data Science', 'Python, R, Hadoop'),
(15, 'Master''s Degree', 2016, 'Data Engineering', 'SQL, Spark, Hadoop'),
(16, 'Bachelor''s Degree', 2018, 'Data Analytics', 'SQL, Excel, Python'),
(17, 'Master''s Degree', 2017, 'Computer Science', 'Java, Python, C');

-- Table: employee_dimension

-- ColumnName Datatype
-- employee_id INT
-- role VARCHAR
-- department VARCHAR
-- experience_years INT
-- salary INT
-- previousyearsalary INT
-- location VARCHAR

CREATE TABLE employee_dimension (
	employee_id INT PRIMARY KEY,
	role VARCHAR(50),
	department VARCHAR(50),
	experience_years INT,
	salary INT,
	previousyearsalary INT,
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
    ROUND(AVG(e.experience_years), 2) AS avg_experience
FROM employee_dimension e
JOIN qualificationandskills q
    ON e.employee_id = q.employee_id
WHERE e.role = 'Data Scientist'
    AND q.technical_skills LIKE '%TensorFlow%';