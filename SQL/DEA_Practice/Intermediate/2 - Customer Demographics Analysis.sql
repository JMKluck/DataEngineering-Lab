-- Find the average age of customers in each city from the customers_prc table 
-- to understand the age demographics of different locations.

/*
PSEUDOCODE:

1. Retrieve customer information from customers_prc.
2. Identify the city and age columns.
3. Group customers by city.
4. Calculate the average customer age for each city.
5. Round the average age to two decimal places.
6. Name the calculated column ave_age.
7. Display each city and its average customer age.
*/

DROP TABLE IF EXISTS customers_prc;

CREATE TABLE customers_prc (
	customerid 	INT PRIMARY KEY,
	name 		VARCHAR(50),
	email 		VARCHAR(100),
	age 		INT,
	city 		VARCHAR(50)
);

INSERT INTO customers_prc (customerid, name, email, age, city) VALUES
(1, 'Alice', 'alice28@gmail.com', 28, 'New York'),
(2, 'Bob', 'bobhere@gmail.com', 35, 'Los Angeles'),
(3, 'Cathy', 'cathy.24@gmail.com', 24, 'Chicago'),
(4, 'David', 'david@gmail.com', 42, 'Houston'),
(5, 'Eve', 'eve29@gmail.com', 29, 'New York');

SELECT city,
       ROUND(AVG(age), 2) as Ave_age
FROM customers_prc 
GROUP BY city
