-- CUMULATIVE ANALYSIS

/* calculate the total sales per year,
the running total of sales over time
and moving average by the price*/
SELECT
order_date,
total_sales,
SUM(total_sales) OVER(ORDER BY order_date) AS running_total,
AVG(avg_price) OVER(ORDER BY order_date) AS moving_avg
FROM(
SELECT
DATETRUNC(year, order_date) AS order_date,
SUM(sales_amount) AS total_sales,
AVG(price) AS avg_price
FROM [gold.fact_sales]
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(year, order_date)
)t