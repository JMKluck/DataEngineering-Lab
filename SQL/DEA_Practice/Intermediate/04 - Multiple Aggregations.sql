-- Calculate the total quantity sold, average price, and the maximum price 
-- for each product category in the sales_prc and products_prc tables.

/*
PSEUDOCODE:

1. Retrieve sales information from sales_prc.
2. Retrieve product information from products_prc.
3. Join both tables using the common product column.
4. Group the records by product category.
5. Calculate the total quantity sold for each category.
6. Calculate the average price for each category.
7. Round the average price to two decimal places.
8. Calculate the maximum price for each category.
9. Display the category, total_quantity_sold,
   avg_price, and max_price.
*/

-- Table: sales_prc
DROP TABLE IF EXISTS sales_prc;

CREATE TABLE sales_prc (
saleid INT PRIMARY KEY,
product VARCHAR(50),
quantitysold INT
);

INSERT INTO sales_prc (saleid, product, quantitysold) VALUES
(1, 'Product A', 100),
(2, 'Product B', 75),
(3, 'Product A', 50),
(4, 'Product C', 120),
(5, 'Product B', 90);

-- Table: products_prc
DROP TABLE IF EXISTS products_prc;

CREATE TABLE products_prc (
productid INT PRIMARY KEY,
productname VARCHAR(50),
price DECIMAL(10, 2),
category VARCHAR(50),
quantityinstock INT
);

INSERT INTO products_prc (productid, productname, price, category, quantityinstock) VALUES
(1, 'Product A', 25.99, 'Electronics', 150),
(2, 'Product B', 34.99, 'Clothing', 100),
(3, 'Product C', 19.99, 'Electronics', 200);

-- Calculate the total quantity sold, average price, and the maximum price 
-- for each product category in the sales_prc and products_prc tables.

SELECT 
	p.category,
	SUM(s.quantitysold) AS total_quantity_sold,
	ROUND(AVG(p.price), 2) AS avg_price,
	MAX(p.price) AS max_price
FROM sales_prc s
JOIN products_prc p 
ON s.product = p.productname
GROUP BY p.category;