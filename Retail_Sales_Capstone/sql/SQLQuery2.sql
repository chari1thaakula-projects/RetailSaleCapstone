USE RetailNovaDB;
GO
select * from dbo.sales_cleaned;

INSERT INTO dbo.sales
SELECT distinct * FROM dbo.sales_cleaned;

drop table sales_cleaned;

SELECT COLUMN_NAME, ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'sales';

SELECT COLUMN_NAME, ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'sales_cleaned';

ALTER TABLE sales
ADD 
    cost_price FLOAT;

INSERT INTO dbo.stores
SELECT distinct * FROM dbo.stores_cleaned;

drop table stores_cleaned;

SELECT 
    (SELECT COUNT(*) FROM sales)     AS sales_rows,
    (SELECT COUNT(*) FROM customers) AS customer_rows,
    (SELECT COUNT(*) FROM products)  AS product_rows,
    (SELECT COUNT(*) FROM stores)    AS store_rows,
    (SELECT COUNT(*) FROM returns)   AS return_rows;



