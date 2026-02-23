-- DATABASE EXPLORATION
-- Explore all objects in the Database
SELECT * FROM INFORMATION_SCHEMA.TABLES

-- Explore all columns in the Database
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'gold.fact_sales'

-- DIMENSION EXPLORATION
-- Explore all countries our customers come from
SELECT
DISTINCT country
FROM [gold.dim_customers]

-- Explore all product catrgories
SELECT
DISTINCT category, subcategory, product_name
FROM [gold.dim_products]
ORDER BY 1, 2, 3

-- DATE EXPLORATION
-- Date of the first and last order
SELECT
MIN(order_date) AS first_order_date,
MAX(order_date) AS last_order_date,
DATEDIFF(year, MIN(order_date), MAX(order_date)) AS year_of_sale -- how many years of sales is available
FROM [gold.fact_sales]

-- the youngest and oldest customer
SELECT
MIN(birthdate) AS oldest_customer,
DATEDIFF(YEAR, MIN(birthdate), GETDATE()) AS oldest_age,
MAX(birthdate) AS youngest_customer,
DATEDIFF(year, MAX(birthdate), GETDATE()) AS youngest_age
FROM [gold.dim_customers]