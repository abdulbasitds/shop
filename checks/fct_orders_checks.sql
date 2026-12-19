-- Run from the shop folder, after: dbt run --select marts
-- duckdb -readonly shop.duckdb < checks/fct_orders_checks.sql

-- 1. One row per order? Both numbers must be equal: 24 and 24.
-- dbt show --inline "select count(*) as n_rows, count(distinct order_id) as orders from fct_orders"
select count(*) as n_rows, count(distinct order_id) as orders from fct_orders;

-- 2. Does revenue match the check from lesson 7? It must be 2880.
-- dbt show --inline "select sum(revenue) as revenue from fct_orders"
select sum(revenue) as revenue from fct_orders;

-- 3. Revenue by product, from the order lines. Standing Desk is first with 924.
select
    p.product_name,
    sum(f.line_revenue) as revenue
from fct_order_items as f
join dim_products as p
    on p.product_id = f.product_id
group by p.product_name
order by revenue desc;
