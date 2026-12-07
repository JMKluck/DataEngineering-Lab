-- Write an SQL query to calculate the total sales amount for each product category 
-- in the sales_prc and products_prc tables.

/*
PSEUDOCODE:

1. Retrieve sales information from sales_prc.
2. Retrieve product information from products_prc.
3. Join both tables using the product name.
4. Calculate the sales amount for each sales record
   by multiplying the quantity sold by the product price.
5. Group the records by product category.
6. Calculate the total sales amount for each category.
7. Name the calculated column total_sales.
8. Display each product category and its total sales amount.
*/

DROP TABLE IF EXISTS sales_prc;

CREATE TABLE sales_prc (
	saleid 			INT PRIMARY KEY,
	product 		VARCHAR(50),
	quantitysold 	INT
);

INSERT INTO sales_prc (
	  saleid
	, product
	, quantitysold) 
VALUES
(1, 'Product A', 100),
(2, 'Product B', 75),
(3, 'Product A', 50),
(4, 'Product C', 120),
(5, 'Product B', 90);

-- Table: products_prc

DROP TABLE IF EXISTS products_prc;

CREATE TABLE products_prc (
	productid 		INT PRIMARY KEY,
	productname 	VARCHAR(50),
	price 			DECIMAL(10, 2),
	category 		VARCHAR(50),
	quantityinstock INT
);

INSERT INTO products_prc (
	  productid
	, productname
	, price
	, category
	, quantityinstock) 
VALUES
(1, 'Product A', 25.99, 'Electronics', 150),
(2, 'Product B', 34.99, 'Clothing', 100),
(3, 'Product C', 19.99, 'Electronics', 200);

-- Write an SQL query to calculate the total sales amount for 
-- each product category in the sales_prc and products_prc tables. 
SELECT 
	p.category,
	ROUND(SUM(s.quantitysold * p.price), 2) AS total_sales_amount
FROM sales_prc s
JOIN products_prc p
	ON s.product = p.productname
GROUP BY p.category;
