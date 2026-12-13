
-- Question:
-- Upload the orders table into PostgreSQL and write a query to retrieve all orders
-- where customer_id is either 1 or 3.

DROP TABLE IF EXISTS orders;

-- Table Name: orders
CREATE TABLE orders (
	order_id  		INT,
 	customer_id 	INT,
  	order_date 		DATE,
	order_amount 	DECIMAL(10,2)
);


INSERT INTO orders VALUES
(101, 1, '2023-01-15', 250.00),
(102, 2, '2023-03-20', 400.00),
(103, 3, '2023-05-10', 300.00),
(104, 1, '2023-06-12', 500.00); 

-- Constraints:
-- The orders table contains valid data.

-- Output Format:
-- A result set with columns:
 

-- PostgreSQL Solution for "IN"
SELECT
	order_id,
	customer_id,
	order_amount
FROM orders
WHERE customer_id IN (1, 3); 

-- PostgreSQL Solution for "ANY"
SELECT
	order_id,
	customer_id,
	order_amount
FROM orders
WHERE order_amount > ANY (
	SELECT 
		order_amount
	FROM orders
	WHERE customer_id = 1 OR customer_id = 3
	); 

-- PostgreSQL Solution for "ALL"
SELECT
	order_id,
	customer_id,
	order_amount
FROM orders
WHERE order_amount > ALL (
	SELECT order_amount
	FROM orders
	WHERE customer_id = 2
	);
	