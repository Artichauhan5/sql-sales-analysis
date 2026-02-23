-- which categories contribute the most to overall sales
WITH category_sales AS 
(
SELECT
p.category,
SUM(f.sales_amount) AS total_sales
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
ON f.product_key = p.product_key
GROUP BY p.category
)
SELECT
*,
SUM(total_sales) OVER() AS overall_sales,
ROUND((CAST (total_sales AS FLOAT)/SUM(total_sales) OVER())*100, 2) AS percentage_of_total
FROM category_sales;

-- which category contribute to the highest quantity
WITH category_quantity AS 
(
SELECT
p.category,
SUM(f.quantity) AS total_quantity
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
ON f.product_key = p.product_key
GROUP BY p.category
)
SELECT
*,
SUM(total_quantity) OVER() AS overall_quantity,
ROUND((CAST (total_quantity AS FLOAT)/SUM(total_quantity) OVER())*100, 2) AS perc_of_quantity
FROM category_quantity
ORDER BY perc_of_quantity DESC

-- which category has the most number of orders
WITH category_orders AS
(
SELECT
p.category,
COUNT(f.order_number) AS total_orders
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
ON f.product_key = p.product_key
GROUP BY p.category
)
SELECT
*,
SUM(total_orders) OVER() AS overall_orders,
ROUND((CAST(total_orders AS float)/SUM(total_orders) OVER())*100, 2) AS perc_of_orders
FROM category_orders