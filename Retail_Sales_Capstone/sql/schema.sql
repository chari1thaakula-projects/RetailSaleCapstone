CREATE DATABASE RetailNovaDB;
GO


USE RetailNovaDB;
GO

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(20),
    age INT,
    signup_date DATE,
    region VARCHAR(50),
    age_group VARCHAR(20)
);

CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    cost_price FLOAT,
    unit_price FLOAT,
    margin_pct FLOAT
);

CREATE TABLE stores (
    store_id VARCHAR(50) PRIMARY KEY,
    store_name VARCHAR(100),
    store_type VARCHAR(50),
    region VARCHAR(50),
    city VARCHAR(50),
    operating_cost FLOAT
);

CREATE TABLE sales (
    order_id VARCHAR(50) PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    store_id VARCHAR(50),
    sales_channel VARCHAR(20),
    quantity INT,
    unit_price FLOAT,
    discount_pct FLOAT,
    total_amount FLOAT,
    profit FLOAT
);

CREATE TABLE returns (
    return_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    return_date DATE,
    return_reason VARCHAR(100)
);

SELECT customer_id
FROM dbo.customers
WHERE customer_id = 'C0059';

SELECT customer_id, COUNT(*) AS cnt
FROM dbo.customers_staging
GROUP BY customer_id
HAVING COUNT(*) > 1;

TRUNCATE TABLE dbo.customers;

SELECT COUNT(*) FROM dbo.customers;

SELECT COLUMN_NAME, ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customers';

SELECT COLUMN_NAME, ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customers_staging';

ALTER TABLE dbo.customers
DROP COLUMN age_group;

INSERT INTO dbo.customers
SELECT distinct * FROM dbo.customers_staging;

ALTER TABLE dbo.customers_staging
ALTER COLUMN age INT;

SELECT age
FROM dbo.customers
WHERE ISNUMERIC(age) = 0
   OR age LIKE '%.%';
UPDATE dbo.customers
SET age = CAST(FLOOR(CAST(age AS FLOAT)) AS INT)
WHERE age LIKE '%.%';

SELECT 
    COLUMN_NAME, 
    DATA_TYPE, 
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customers';

UPDATE dbo.customers_staging
SET age = CAST(FLOOR(CAST(age AS FLOAT)) AS INT)
WHERE age LIKE '%.%';

SELECT signup_date
FROM dbo.customers_staging
WHERE TRY_CONVERT(DATE, signup_date) IS NULL;

select COLUMN_NAME, 
    DATA_TYPE, 
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'customers_staging';

drop table customers_staging;

INSERT INTO dbo.products
SELECT distinct * FROM dbo.products_staging;

drop table products_staging;

INSERT INTO dbo.returns
SELECT distinct * FROM dbo.returns_staging;

drop table returns_staging;






