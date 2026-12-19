# Raw data profile (shop.duckdb)

| table           | rows | key           | key unique?      |
|-----------------|------|---------------|------------------|
| raw_orders      | 31   | order_id      | no (1003 twice)  |
| raw_order_items | 40   | order_item_id | yes              |
| raw_customers   | 10   | customer_id   | yes              |
| raw_products    | 8    | product_id    | yes              |

## Known problems

- raw_orders: order 1003 is loaded twice (identical rows), so there are 30 orders
- raw_orders.status: `completed`, `Completed` and ` COMPLETED` are one status. The last one starts with a space.
- Nulls: none in any column

## Good to know

- raw_orders.order_date runs from 2026-01-05 to 2026-03-30
- 9 orders have more than one line in raw_order_items. Order 1001 has three.
- raw_order_items.unit_price is lower than raw_products.price on 11 of 40 lines, and equal on the rest
