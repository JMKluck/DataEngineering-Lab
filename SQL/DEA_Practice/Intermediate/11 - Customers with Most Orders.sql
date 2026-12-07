-- Find the customers with the most orders and the number of orders they placed.

/*
PSEUDOCODE:

1. Retrieve customer information from customers_prc.
2. Retrieve order information from orders_prc.
3. Join both tables using the customer ID.
4. Group the records by customer ID and customer name.
5. Count the number of orders placed by each customer.
6. Determine the highest number of orders placed.
7. Identify all customers whose order count equals
   the highest order count.
8. Name the calculated column order_count.
9. Display the qualifying customer names and
   their number of orders.
*/

-- Table: customers_prc
DROP TABLE IF EXISTS customers_prc;

CREATE TABLE customers_prc (
	  customerid 	INT PRIMARY KEY
	, name 			VARCHAR(50)
	, email 		VARCHAR(100)
	, age 			INT
	, city 			VARCHAR(50)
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

-- Find the customers with the most orders and the number of orders they placed.
SELECT 
	  c.name
	, COUNT(o.order_id) AS order_count
FROM customers_prc c
JOIN orders_prc o
	ON c.customerid = o.customer_id
GROUP BY c.customerid, c.name
HAVING COUNT(o.order_id) = (
	SELECT MAX(order_count)
	FROM (
		SELECT COUNT(order_id) AS order_count
		FROM orders_prc
		GROUP BY customer_id
		) as order_summary 
);
