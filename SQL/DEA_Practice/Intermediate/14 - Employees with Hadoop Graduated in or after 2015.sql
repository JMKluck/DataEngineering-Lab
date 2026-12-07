-- Find employees who have a technical skill in Hadoop and graduated in or after 2015.

/*
PSEUDOCODE:

1. Retrieve employee qualification and technical skills
   information from qualificationandskills.
2. Identify the employee_id, graduation_year,
   and technical_skills columns.
3. Filter employees whose technical skills include Hadoop.
4. Filter employees who graduated in or after 2015.
5. Ensure both conditions are satisfied.
6. Display the qualifying employees and their relevant
   qualification and technical skills information.
*/

-- Table: qualificationandskills
DROP TABLE IF EXISTS qualificationandskills;
CREATE TABLE qualificationandskills (
	Employee_ID 		INT PRIMARY KEY,
	Education_Level 	VARCHAR(50),
	Graduation_Year 	INT,
	Field_Of_Study 		VARCHAR(100),
	Technical_Skills	VARCHAR(200)
);

INSERT INTO qualificationandskills (Employee_ID, Education_Level, Graduation_Year, Field_Of_Study, Technical_Skills) VALUES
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

-- Find employees who have a technical skill in Hadoop and graduated in or after 2015.
-- Solution:
SELECT 
	Employee_ID, 
	Education_Level, 
	Graduation_Year, 
	Field_Of_Study, 
	Technical_Skills
FROM qualificationandskills
WHERE Graduation_Year >= 2015
	AND Technical_Skills LIKE '%Hadoop%';