-- PERFORMANCE ANALYSIS

-- comparing sales of products to both average sales of the product and previous year's sales
WITH yearly_product_sales AS (
SELECT
YEAR(order_date) AS year,
p.product_name,
SUM(f.sales_amount) AS current_sales
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
ON f.product_key = p.product_key
WHERE order_date IS NOT NULL
GROUP BY 
YEAR(order_date),
p.product_name)
SELECT
*,
AVG(current_sales) OVER(PARTITION BY product_name) AS avg_Sales,
current_sales - AVG(current_sales) OVER(PARTITION BY product_name) AS diff_avg,
CASE WHEN current_sales - AVG(current_sales) OVER(PARTITION BY product_name) > 0 THEN 'Above Average'
     WHEN current_sales - AVG(current_sales) OVER(PARTITION BY product_name) < 0 THEN 'Below Average'
     ELSE 'Average'
END avg_change,
LAG(current_sales) OVER(PARTITION BY product_name ORDER BY year) AS py_sales,
current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY year) AS diff_py,
CASE WHEN current_sales -  LAG(current_sales) OVER(PARTITION BY product_name ORDER BY year) > 0 THEN 'Increase'
     WHEN current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY year) < 0 THEN 'Decrease'
     ELSE 'Same'
END py_change
FROM yearly_product_sales
ORDER BY product_name, year
