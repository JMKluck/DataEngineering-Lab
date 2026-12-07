-- Write an SQL query to find the total number of orders in the orders_prc table.

/*
PSEUDOCODE:

1. Retrieve order information from orders_prc.
2. Count the total number of records in the table.
3. Name the calculated column total_orders.
4. Display the total number of orders.
*/

DROP TABLE IF EXISTS orders_prc;

CREATE TABLE orders_prc (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
amount DECIMAL(10,2)
);

INSERT INTO orders_prc (order_id, customer_id, order_date, amount) VALUES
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

SELECT COUNT(*) AS total_orders
FROM orders_prc;