# Data dictionary: shop raw tables

## raw_orders: one row per order, after removing the duplicate

Revenue rule: only completed and shipped orders count as revenue.

Known faults:

- Order 1003 is loaded twice. Keep one row per order_id.
- status is spelled three ways: `completed`, `Completed` and ` COMPLETED`. Trim and lowercase it.

| column | type | key | meaning | allowed values |
|---|---|---|---|---|
| order_id | INTEGER | PK | Order number | unique after cleaning, not null |
| customer_id | INTEGER | FK | Buyer, see raw_customers | not null |
| order_date | DATE | | Day the order was placed | not null |
| status | VARCHAR | | State of the order | completed, shipped, cancelled, returned |

## raw_order_items: one row per product in an order

| column | type | key | meaning | allowed values |
|---|---|---|---|---|
| order_item_id | INTEGER | PK | Line number | unique, not null |
| order_id | INTEGER | FK | Order, see raw_orders | not null |
| product_id | INTEGER | FK | Product, see raw_products | not null |
| quantity | INTEGER | | Units bought | 1 or more |
| unit_price | DECIMAL(10,2) | | Paid per unit, after discount | 0 or more |

## raw_customers: one row per customer

| column | type | key | meaning | allowed values |
|---|---|---|---|---|
| customer_id | INTEGER | PK | Customer number | unique, not null |
| first_name | VARCHAR | | First name, personal data | not null |
| last_name | VARCHAR | | Last name, personal data | not null |
| email | VARCHAR | | Email address, personal data | unique, not null |

## raw_products: one row per product

| column | type | key | meaning | allowed values |
|---|---|---|---|---|
| product_id | INTEGER | PK | Product number | unique, not null |
| product_name | VARCHAR | | Name shown in the shop | not null |
| category | VARCHAR | | Product group | home, furniture, stationery, electronics |
| price | DECIMAL(10,2) | | List price today, not the price paid | 0 or more |

## Business rules

1. Revenue is never negative.
2. Revenue of an order equals the sum of `quantity * unit_price` over its items.
3. No order is dated in the future.
