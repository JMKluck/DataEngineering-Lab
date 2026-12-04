-- SQL Mock Interview #001
-- Top 3 Product Categories by Revenue

-- Pseudocode:
-- Step 1: Identify the required tables.
-- Step 2: Join products and sales using product_id.
-- Step 3: Group the results by product_category.
-- Step 4: Calculate total revenue using SUM().
-- Step 5: Sort total revenue in descending order.
-- Step 6: Return only the top three categories.


-- SQL Solution:

SELECT 
	p.product_category, 
	SUM(s.total_revenue) AS total_revenue 
FROM products p 
JOIN sales s 
	ON p.product_id = s.product_id
GROUP BY p.product_category 
ORDER BY total_revenue DESC 
LIMIT 3; 