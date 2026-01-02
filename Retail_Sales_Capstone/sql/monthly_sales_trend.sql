/* What is the monthly sales trend? */

USE RetailNovaDB;
GO

SELECT
    FORMAT(order_date, 'yyyy-MM') AS sales_month,
    SUM(total_amount) AS monthly_sales
FROM sales
GROUP BY FORMAT(order_date, 'yyyy-MM')
ORDER BY sales_month;

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(total_amount) AS monthly_sales
FROM sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY sales_year, sales_month;
