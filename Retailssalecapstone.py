import pandas as pd
import numpy as np
import mysql.connector

# ===============================
# LOAD CSV FILES
# ===============================
customers = pd.read_csv("data/raw/customers.csv")
products  = pd.read_csv("data/raw/products.csv")
sales     = pd.read_csv("data/raw/sales_data.csv")
stores    = pd.read_csv("data/raw/stores.csv")
returns   = pd.read_csv("data/raw/returns.csv")

# ===============================
# DATA CLEANING
# ===============================

# Customers
customers["age"] = customers["age"].fillna(customers["age"].mean())

# Products
products["brand"] = products["brand"].fillna("Unknown")

# Stores
stores["operating_cost"] = (
    stores["operating_cost"]
    .astype(str)
    .str.replace(",", "")
    .astype(float)
)

# Sales
sales["store_id"] = sales["store_id"].fillna("ONLINE")
sales["discount_pct"] = sales["discount_pct"].fillna(0)

# Convert dates
customers["signup_date"] = pd.to_datetime(customers["signup_date"])
sales["order_date"] = pd.to_datetime(sales["order_date"])
returns["return_date"] = pd.to_datetime(returns["return_date"])

# ===============================
# FEATURE ENGINEERING
# ===============================

# Merge cost price
sales = sales.merge(
    products[["product_id", "cost_price"]],
    on="product_id",
    how="left"
)

# Profit calculation
sales["profit"] = (
    (sales["unit_price"] * sales["quantity"]) * (1 - sales["discount_pct"])
) - (sales["cost_price"] * sales["quantity"])

# ===============================
# MYSQL CONNECTION
# ===============================
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Charitha@123",
    database="retailnova_db"
)
cursor = conn.cursor()
print("✅ Connected to MySQL")

# ===============================
# SAFE INSERT FUNCTION
# ===============================
def load_table(df, table_name):
    cols = ",".join(df.columns)
    placeholders = ",".join(["%s"] * len(df.columns))

    sql = f"""
    INSERT IGNORE INTO {table_name} ({cols})
    VALUES ({placeholders})
    """

    cursor.executemany(sql, df.values.tolist())
    conn.commit()
    print(f"Loaded {table_name}")

# ===============================
# LOAD DATA (ORDER MATTERS)
# ===============================
load_table(customers, "customers")
load_table(products, "products")
load_table(stores, "stores")
load_table(sales, "sales")
load_table(returns, "returnss")

# ===============================
# BUSINESS QUESTIONS
# ===============================

queries = {

"Q1_Total_Revenue_Last_12_Months": """
SELECT SUM(total_amount)
FROM sales
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH);
""",

"Q2_Top_5_Products_By_Quantity": """
SELECT product_id, SUM(quantity) qty
FROM sales
GROUP BY product_id
ORDER BY qty DESC
LIMIT 5;
""",

"Q3_Customers_By_Region": """
SELECT region, COUNT(*) 
FROM customers
GROUP BY region;
""",

"Q4_Highest_Profit_Store": """
SELECT store_id, SUM(profit) profit
FROM sales
GROUP BY store_id
ORDER BY profit DESC
LIMIT 1;
""",

"Q5_Return_Rate_By_Category": """
SELECT p.category,
COUNT(r.return_id) / COUNT(s.order_id) AS return_rate
FROM sales s
LEFT JOIN returnss r ON s.order_id = r.order_id
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category;
""",

"Q6_Avg_Revenue_By_Age": """
SELECT FLOOR(age/10)*10 AS age_group,
AVG(total_amount)
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY age_group;
"""
}

# ===============================
# EXECUTE & DISPLAY RESULTS
# ===============================
for q, sql in queries.items():
    print(f"\n--- {q} ---")
    cursor.execute(sql)
    for row in cursor.fetchall():
        print(row)

cursor.close()
conn.close()
print("✅ Analysis Complete")
