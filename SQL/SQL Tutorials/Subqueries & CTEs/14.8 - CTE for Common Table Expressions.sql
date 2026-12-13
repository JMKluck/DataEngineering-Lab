-- Question:
-- 	Upload the orders table into PostgreSQL and write a query using a Common 
-- 	Table Expression (CTE) to retrieve orders where the order_amount is greater 
-- 	than the average order amount.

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
(102, 2, '2023-03-20', 400.00),
(103, 3, '2023-05-10', 300.00),
(104, 1, '2023-06-12', 500.00); 

-- Output Format:

-- Sample Output:
-- order_id 	customer_id		order_amount
-- 	102			2			400.00
-- 	104			1			500.00

-- PostgreSQL Solution for CTE:

WITH avg_order AS (
	SELECT AVG(order_amount) AS avg_amount
	FROM orders
)

SELECT
	order_id,
	customer_id,
	order_amount
FROM orders
WHERE order_amount > (
	SELECT avg_amount
	FROM avg_order
); 

-- Note:   The CTE (avg_order) creates a temporary result set that can be 
-- 		   referenced later in the main query.