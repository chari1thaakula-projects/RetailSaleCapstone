-- ===============================
-- DATABASE SETUP
-- ===============================
DROP DATABASE IF EXISTS retailnova_db;
CREATE DATABASE retailnova_db;
USE retailnova_db;

-- ===============================
-- CUSTOMERS
-- ===============================
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name  VARCHAR(50),
    last_name   VARCHAR(50),
    gender      VARCHAR(10),
    age         INT,
    signup_date DATE,
    region      VARCHAR(50)
);

-- ===============================
-- PRODUCTS
-- ===============================
CREATE TABLE products (
    product_id    VARCHAR(20) PRIMARY KEY,
    product_name  VARCHAR(100),
    category      VARCHAR(50),
    brand         VARCHAR(50),
    cost_price    DECIMAL(10,2),
    unit_price    DECIMAL(10,2),
    margin_pct    DECIMAL(6,4)
);

-- ===============================
-- STORES
-- ===============================
CREATE TABLE stores (
    store_id        VARCHAR(20) PRIMARY KEY,
    store_name      VARCHAR(100),
    store_type      VARCHAR(50),
    region          VARCHAR(50),
    city            VARCHAR(50),
    operating_cost  DECIMAL(12,2)
);

-- ===============================
-- SALES
-- ===============================
CREATE TABLE sales (
    order_id      VARCHAR(30) PRIMARY KEY,
    order_date    DATE,
    customer_id   VARCHAR(20),
    product_id    VARCHAR(20),
    store_id      VARCHAR(20),
    sales_channel VARCHAR(20),
    quantity      INT,
    unit_price    DECIMAL(10,2),
    discount_pct  DECIMAL(5,2),
    total_amount  DECIMAL(12,2),
    cost_price    DECIMAL(10,2),
    profit        DECIMAL(12,2),

    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_product  FOREIGN KEY (product_id)  REFERENCES products(product_id),
    CONSTRAINT fk_store    FOREIGN KEY (store_id)    REFERENCES stores(store_id)
);

-- ===============================
-- RETURNS (TABLE NAME FIXED)
-- ===============================
CREATE TABLE returnss (
    return_id     VARCHAR(20) PRIMARY KEY,
    order_id      VARCHAR(30),
    return_date   DATE,
    return_reason VARCHAR(100),

    CONSTRAINT fk_sales_return FOREIGN KEY (order_id) REFERENCES sales(order_id)
);
