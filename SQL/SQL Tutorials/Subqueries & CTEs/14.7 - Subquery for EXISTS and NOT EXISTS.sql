-- Question: 
-- EXISTS 
-- Upload the customers and orders tables into PostgreSQL and write a query to retrieve 
-- customers who have placed at least one order using EXISTS.

DROP TABLE IF EXISTS customers; 

-- Table Name: customers
CREATE TABLE customers (
	customer_id 	INT,
	customer_name 	VARCHAR(100),
	age 			INT,
	city 			VARCHAR(50),
	email 			VARCHAR(100),
	address 		VARCHAR(200)
	);

INSERT INTO customers VALUES
(1, 'John Doe', 30, 'NYC', 'john.doe@email.com', '123 Main Street'),
(2, 'Jane Smith', 25, 'LA', 'jane.smith@email.com', '456 Oak Avenue'),
(3, 'Mike Johnson', 35, 'CHI', 'mike.johnson@email.com', '789 Pine Boulevard'); 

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
(102, 2, '2023-03-20', 400.00); 


-- Output Format:
-- A result set with the following columns:
--     customer_id
--     customer_name

-- Sample Output:
-- customer_id 	customer_name 
-- 	1			John Doe
-- 	2			Jane Smith

 
-- PostgreSQL Solution: Subquery for EXISTS 
SELECT
	customer_id,
	customer_name
FROM customers c
WHERE EXISTS (
	SELECT 1
	FROM orders o
	WHERE o.customer_id = c.customer_id
); 

 
-- NOT EXISTS
-- Question:
-- Upload the customers and orders tables into PostgreSQL and write a query to 
-- retrieve customers who have not placed any orders using NOT EXISTS.

-- Sample Output:

-- customer_id 	customer_name
-- 	3			Mike Johnson

-- PostgreSQL Solution FOR NOT EXISTS:

SELECT
	customer_id,
	customer_name
FROM customers c
WHERE NOT EXISTS (
	SELECT 1
	FROM orders o
	WHERE o.customer_id = c.customer_id
); 

