-- Find the largest order (maximum amount) for each customer and list the customer's name along with the order amount.

/*
PSEUDOCODE:

1. Retrieve customer information from customers_prc.
2. Retrieve order information from orders_prc.
3. Join both tables using the customer ID.
4. Group the records by customer ID and customer name.
5. Determine the maximum order amount for each customer.
6. Name the calculated column largest_order.
7. Display each customer's name and largest order amount.
*/

-- Table: orders_prc
DROP TABLE IF EXISTS orders_prc;

CREATE TABLE orders_prc (
	order_id 	INT PRIMARY KEY,
	customer_id INT,
	order_date 	DATE,
	amount 		DECIMAL(10,2)
);

INSERT INTO orders_prc (
 	  order_id
	, customer_id
	, order_date
	, amount
) VALUES
(1, 1, '2021-01-16', 100.00),
(2, 2, '2021-01-24', 75.50),
(3, 3, '2021-02-05', 120.00),
(4, 1, '2022-02-10', 45.75),
(5, 4, '2022-03-01', 220.00),
(6, 2, '2022-03-10', 90.25),
(7, 5, '2022-04-10', 65.00),
(8, 1, '2023-04-23', 110.50),
(9, 3, '2023-05-05', 95.75),
(10, 2, '2023-05-14', 150.00),
(11, 1, '2022-06-11', 100.25),
(12, 2, '2022-01-10', 190.25);

-- Table: customers_prc 
DROP TABLE IF EXISTS customers_prc;

CREATE TABLE customers_prc (
	customerid 	INT PRIMARY KEY,
	name 	 	VARCHAR(50),
	email 		VARCHAR(100),
	age 		INT,
	city 		VARCHAR(50)
);

 
INSERT INTO customers_prc (
	customerid, 
	name, 
	email, 
	age, 
	city
) VALUES

(1, 'Alice', 'alice28@gmail.com', 28, 'New York'),
(2, 'Bob', 'bobhere@gmail.com', 35, 'Los Angeles'),
(3, 'Cathy', 'cathy.24@gmail.com', 24, 'Chicago'),
(4, 'David', 'david@gmail.com', 42, 'Houston'),
(5, 'Eve', 'eve29@gmail.com', 29, 'New York');

-- Solution:
-- Find the largest order (maximum amount) for each customer and list the 
-- customer's name along with the order amount.

SELECT 
	c.name,
   	MAX(o.amount) AS LargestOrderAmount
FROM customers_prc c
JOIN orders_prc o
	ON c.customerid = o.customer_id
GROUP BY c.name
ORDER BY c.name;