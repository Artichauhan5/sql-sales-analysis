-- which 5 products generated the highest revenue
SELECT TOP 5
p.product_name,
SUM(f.sales_amount) AS total_revenue
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC

-- 5 worst performing products by sales
SELECT TOP 5
p.product_name,
SUM(f.sales_amount) AS total_revenue
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue 

-- top 10 customers who have generated the highest revenue
SELECT TOP 10
c.customer_id,
c.first_name,
c.last_name,
SUM(f.sales_amount) AS total_revenue
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_customers] c
ON f.customer_key = c.customer_key
GROUP BY 
c.customer_id,
c.first_name,
c.last_name
ORDER BY total_revenue DESC

-- 3 customers with the fewest orders placed
SELECT TOP 3
c.customer_id,
c.first_name,
c.last_name,
COUNT(f.order_number) AS total_orders
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_customers] c
ON c.customer_key = f.customer_key
GROUP BY 
c.customer_id,
c.first_name,
c.last_name
ORDER BY total_orders