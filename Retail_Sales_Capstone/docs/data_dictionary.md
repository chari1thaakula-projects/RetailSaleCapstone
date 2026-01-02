# Data Dictionary

## customers
- customer_id: Unique identifier for each customer
- first_name: Customer first name
- last_name: Customer last name
- gender: Gender of the customer
- age: Customer age
- signup_date: Date the customer registered
- region: Geographic region of the customer

## products
- product_id: Unique identifier for each product
- product_name: Name of the product
- category: Product category
- brand: Brand name
- cost_price: Cost to acquire/manufacture the product
- unit_price: Selling price per unit
- margin_pct: Profit margin percentage

## stores
- store_id: Unique identifier for each store
- store_name: Store name
- store_type: Type of store (Physical / Online)
- region: Store region
- city: Store city
- operating_cost: Monthly operating cost of the store

## sales
- order_id: Unique order identifier
- order_date: Date of purchase
- customer_id: Reference to customers table
- product_id: Reference to products table
- store_id: Reference to stores table
- sales_channel: Online or In-store
- quantity: Number of units sold
- unit_price: Price per unit at time of sale
- discount_pct: Discount percentage applied
- total_amount: Final sale value after discount
- cost_price: Cost per unit
- profit: Revenue minus cost

## returns
- return_id: Unique return identifier
- order_id: Reference to sales order
- return_date: Date the product was returned
- return_reason: Reason for return
