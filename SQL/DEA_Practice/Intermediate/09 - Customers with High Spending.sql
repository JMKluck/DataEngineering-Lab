-- Find the customers who have a total spending (sum of "amount") greater than $250.

/*
PSEUDOCODE:

1. Retrieve customer information from customers_prc.
2. Retrieve order information from orders_prc.
3. Join both tables using the customer ID.
4. Group the records by customer ID and customer name.
5. Calculate the total spending for each customer
   by adding together their order amounts.
6. Filter customers whose total spending exceeds $250.
7. Round the total spending to two decimal places.
8. Name the calculated column total_spending.
9. Display the customer ID, name, and total spending.
*/

-- Table: customers_prc
DROP TABLE IF EXISTS customers_prc;

CREATE TABLE customers_prc (
	customerid 	INT PRIMARY KEY,
	name 		VARCHAR(50),
	email 		VARCHAR(100),
	age 		INT,
	city 		VARCHAR(50)
);

INSERT INTO customers_prc (
	  customerid
	, name
	, email
	, age
	, city) 
VALUES
(1, 'Alice', 'alice28@gmail.com', 28, 'New York'),
(2, 'Bob', 'bobhere@gmail.com', 35, 'Los Angeles'),
(3, 'Cathy', 'cathy.24@gmail.com', 24, 'Chicago'),
(4, 'David', 'david@gmail.com', 42, 'Houston'),
(5, 'Eve', 'eve29@gmail.com', 29, 'New York');

-- Table: orders_prc
DROP TABLE IF EXISTS orders_prc;

CREATE TABLE orders_prc (
	  order_id 		INT PRIMARY KEY
	, customer_id 	INT
	, order_date 	DATE
	, amount 		INT
);

INSERT INTO orders_prc (
   	  order_id
	, customer_id
	, order_date
	, amount) 
VALUES
(1, 1, '2021-01-16', 100),
(2, 2, '2021-01-24', 75.5),
(3, 3, '2021-02-05', 120),
(4, 1, '2022-02-10', 45.75),
(5, 4, '2022-03-01', 220),
(6, 2, '2022-03-10', 90.25),
(7, 5, '2022-04-10', 65),
(8, 1, '2023-04-23', 110.5),
(9, 3, '2023-05-05', 95.75),
(10, 2, '2023-05-14', 150),
(11, 1, '2022-06-11', 100.25),
(12, 2, '2022-01-10', 190.25);

-- Find the customers who have a total spending (sum of "amount") greater than $250.
SELECT c.name
FROM customers_prc c
JOIN orders_prc o
	ON c.customerid = o.customer_id

GROUP BY c.customerid, c.name
HAVING SUM(o.amount) > 250; 


