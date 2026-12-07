
-- Write an SQL query to count the number of customers in three age ranges: 
-- under 30, 30 to 40, and over 40, in the customers_prc table.

/*
PSEUDOCODE:

1. Retrieve customer information from customers_prc.
2. Identify the age column.
3. Count customers whose age is less than 30.
4. Name the calculated column under_30.
5. Count customers whose age is between 30 and 40,
   including both 30 and 40.
6. Name the calculated column between_30_40.
7. Count customers whose age is greater than 40.
8. Name the calculated column over_40.
9. Display all three customer counts in a single row.
*/

DROP TABLE IF EXISTS customers_prc;

CREATE TABLE customers_prc (
	customerid INT PRIMARY KEY,
	name VARCHAR(50),
	email VARCHAR(100),
	age INT,
	city VARCHAR(50)
);

INSERT INTO customers_prc (customerid, name, email, age, city) VALUES
(1, 'Alice', 'alice28@gmail.com', 28, 'New York'),
(2, 'Bob', 'bobhere@gmail.com', 35, 'Los Angeles'),
(3, 'Cathy', 'cathy.24@gmail.com', 24, 'Chicago'),
(4, 'David', 'david@gmail.com', 42, 'Houston'),
(5, 'Eve', 'eve29@gmail.com', 29, 'New York');

-- Write an SQL query to count the number of customers in three age ranges: 
-- under 30, 30 to 40, and over 40, in the customers_prc table.

SELECT 
	SUM(CASE WHEN age < 30 THEN 1 ELSE 0 END) AS under_30,
	SUM(CASE WHEN age BETWEEN 30 AND 40 THEN 1 ELSE 0 END) AS between_30_40,
	SUM(CASE WHEN age > 40 THEN 1 ELSE 0 END) AS over_40
FROM customers_prc;