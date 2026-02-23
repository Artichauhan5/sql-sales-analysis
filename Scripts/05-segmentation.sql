--DATA SEGMENTATION

-- segment products into cost ranges and count how many products fall into each segment
SELECT
cost_ranges,
COUNT(*) AS count_of_products
FROM(
SELECT
product_key,
product_name,
cost,
CASE WHEN cost < 100 THEN 'Below 100'
     WHEN cost BETWEEN 100 AND 500 THEN '100-500'
     WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
     ELSE 'Above 1000'
END cost_ranges
FROM [gold.dim_products])t
GROUP BY cost_ranges;

/* grouping customers into segments on the basis of their behaviour
VIP: customers with atleast 12 months of purchasing history and total spending more than 5000
Regular: customers with atleast 12 months of history and spending <= 5000
New: customers with the life span less than 12 months
And find the total number of customers of each group */
WITH customer_behaviour AS 
(
SELECT
c.customer_key,
SUM(f.sales_amount) AS total_amount,
MIN(order_date) AS first_order,
MAX(order_date) AS last_order,
DATEDIFF(month, MIN(order_date), MAX(order_date)) AS span
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_customers] c
ON f.customer_key = c.customer_key
GROUP BY c.customer_key
)
SELECT
segmentation,
COUNT(customer_key) AS total_customers
FROM(
SELECT
*,
CASE WHEN span >= 12 AND total_amount > 5000 THEN 'VIP'
     WHEN span >= 12 AND total_amount <= 5000 THEN 'Regular'
     ELSE 'New'
END segmentation
FROM customer_behaviour)t
GROUP BY segmentation
