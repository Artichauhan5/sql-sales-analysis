-- MEASURES EXPLORATION

-- Generating a report that shows all key metrics of a business
SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM [gold.fact_sales]
UNION ALL
SELECT 'Total Quantity Sold' AS measure_name, SUM(quantity) AS quantity_sold FROM [gold.fact_sales]
UNION ALL 
SELECT 'Average Selling Price', AVG(price) AS avg_price FROM [gold.fact_sales]
UNION ALL
SELECT 'Total Orders', COUNT(DISTINCT order_number) AS actual_orders FROM [gold.fact_sales]
UNION ALL
SELECT 'Total Products', COUNT(product_key) AS total_products FROM [gold.dim_products]
UNION ALL
SELECT 'Total Customers', COUNT(DISTINCT customer_key) AS customers_ordered FROM [gold.fact_sales]

-- Total Sales
SELECT
SUM(sales_amount) AS total_sales
FROM [gold.fact_sales]

-- Items sold
SELECT
SUM(quantity) AS quantity_sold
FROM [gold.fact_sales]

-- average selling price
SELECT
AVG(price) AS avg_price
FROM [gold.fact_sales]

-- total number of orders
SELECT
COUNT(order_number) AS total_orders,
COUNT(DISTINCT order_number) AS actual_orders
FROM [gold.fact_sales]

-- total number of products
SELECT
COUNT(product_key) AS total_products
FROM [gold.dim_products]

-- total number of customer
SELECT
COUNT(customer_key) AS total_customers
FROM [gold.dim_customers]

-- total customers who have ordered
SELECT
COUNT(DISTINCT customer_key) AS customers_ordered
FROM [gold.fact_sales]