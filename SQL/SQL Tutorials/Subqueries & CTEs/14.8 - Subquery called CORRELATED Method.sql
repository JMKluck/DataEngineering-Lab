-- Question:
-- Upload the orders table into PostgreSQL and write a query to retrieve orders
-- where the order_amount is greater than the average order amount of that same customer.

DROP TABLE IF EXISTS orders;

-- Table Name: orders
CREATE TABLE orders (
	order_id 		INT,
	customer_id 	INT,
	order_date 		DATE,
	order_amount 	DECIMAL(10,2)
);

INSERT INTO orders VALUES
(101, 1, '2023-01-15', 250.00),
(102, 1, '2023-03-10', 450.00),
(103, 2, '2023-02-20', 300.00),
(104, 2, '2023-04-25', 500.00),
(105, 3, '2023-05-15', 400.00); 

-- Constraints:
-- The orders table contains valid data.

-- Output Format:
-- A result set with the following columns:
--     order_id
--     customer_id
--     order_amount

-- Sample Output:

-- order_id	customer_id		order_amount
-- 102 			1			450.00
-- 104 			2			500.00

-- PostgreSQL Solution:
-- Note: This is a correlated subquery because the inner query depends on 
-- 	     the outer query (o1.customer_id) and runs for each row of the outer query.
--       Only Table can use o1.customer_id   and   o2.customer_id
SELECT
	o1.order_id,
   	o1.customer_id,
	o1.order_amount

FROM orders o1
WHERE o1.order_amount >
	( 	SELECT AVG(o2.order_amount)
		FROM orders o2
		WHERE o2.customer_id = o1.customer_id
	); 

