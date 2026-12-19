# Star schema plan

The marts read from staging with `ref()`. Both fact tables keep only completed and shipped orders. Revenue is `quantity * unit_price`, the price paid. Never use `list_price` for revenue.

## dim_customers

- Grain: one row per customer
- Primary key: `customer_id`
- Reads from: `stg_customers`, no joins
- Columns: every column of `stg_customers`, listed by name
- Tests: `customer_id` unique and not_null

## dim_products

- Grain: one row per product
- Primary key: `product_id`
- Reads from: `stg_products`, no joins
- Columns: `product_id`, `product_name`, `category`, `list_price`
- Tests: `product_id` unique and not_null

## fct_orders

- Grain: one row per completed or shipped order
- Primary key: `order_id`
- Foreign key: `customer_id` to `dim_customers`
- Reads from: `stg_orders` and `stg_order_items`
- Join: sum the items per `order_id` first, then join on `order_id`. The join cannot multiply rows.
- Columns: `order_id`, `customer_id`, `order_date`, `revenue`
- Tests: `order_id` unique and not_null, `customer_id` not_null and relationships to `dim_customers`, `revenue` not_null

## fct_order_items

- Grain: one row per line of a completed or shipped order
- Primary key: `order_item_id`
- Foreign keys: `order_id` to `fct_orders`, `product_id` to `dim_products`, `customer_id` to `dim_customers`
- Reads from: `stg_order_items` and `stg_orders`
- Join: each line joins its one order on `order_id`. The join cannot multiply rows.
- Columns: `order_item_id`, `order_id`, `product_id`, `customer_id`, `order_date`, `quantity`, `unit_price`, `line_revenue`
- `line_revenue` is `quantity * unit_price`
- Tests: `order_item_id` unique and not_null, `order_id` relationships to `fct_orders`, `product_id` relationships to `dim_products`

## How to use the two fact tables

- Count orders and add up order revenue on `fct_orders`.
- Use `fct_order_items` for questions about products.
- Never use `count(*)` on `fct_order_items` to count orders.

## Checks after the build

- `fct_orders` has as many rows as there are completed and shipped orders in `stg_orders`: 24.
- `fct_orders.revenue` and `fct_order_items.line_revenue` add up to the same total: 2,880.
