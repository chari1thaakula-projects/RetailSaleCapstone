# Data Model

The project follows a star schema design.

## Fact Table
- sales

## Dimension Tables
- customers
- products
- stores
- returns

## Relationships
- sales.customer_id → customers.customer_id
- sales.product_id → products.product_id
- sales.store_id → stores.store_id
- returns.order_id → sales.order_id

## Design Rationale
- Sales acts as the central fact table containing transactional data
- Dimension tables provide descriptive attributes for slicing and analysis
- The model supports efficient querying and dashboard performance
