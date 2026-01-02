/*What is the total revenue generated in the last 12 months?*/

SELECT 
    SUM(total_amount) AS total_revenue_last_12_months
FROM sales
WHERE order_date >= DATEADD(MONTH, -12, CAST(GETDATE() AS DATE));


/*Which are the Top 5 Best-Selling Products by Quantity?*/

SELECT TOP 5
    p.product_name,
    SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

/*How many customers are from each region?*/

SELECT 
    region,
    COUNT(*) AS customer_count
FROM customers
GROUP BY region
ORDER BY customer_count DESC;

/*Which store has the highest profit in the past year?*/

SELECT TOP 1
    st.store_name,
    SUM(s.profit) AS total_profit_last_year
FROM sales s
JOIN stores st
    ON s.store_id = st.store_id
WHERE s.order_date >= DATEADD(YEAR, -1, CAST(GETDATE() AS DATE))
  AND s.store_id <> 'ONLINE'
GROUP BY st.store_name
ORDER BY total_profit_last_year DESC;

/*What is the return rate by product category?*/

SELECT
    p.category,
    COUNT(DISTINCT r.order_id) * 100.0 / COUNT(DISTINCT s.order_id) AS return_rate_pct
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
LEFT JOIN returns r
    ON s.order_id = r.order_id
GROUP BY p.category
ORDER BY return_rate_pct DESC;






