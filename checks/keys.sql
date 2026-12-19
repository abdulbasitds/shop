-- Run from the shop folder: duckdb -readonly shop.duckdb < checks/keys.sql
select 'raw_order_items' as tbl,
       count(*) as n, count(distinct order_item_id) as ids
from raw_order_items
union all
select 'raw_customers', count(*), count(distinct customer_id)
from raw_customers
union all
select 'raw_products', count(*), count(distinct product_id)
from raw_products;
