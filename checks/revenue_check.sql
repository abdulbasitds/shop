-- Check the agent's revenue numbers yourself.
-- Run from the shop folder: duckdb -readonly shop.duckdb < checks/revenue_check.sql
--
-- all_orders, all_revenue          every order, whatever its status: 30 and 4685
-- counted_orders, counted_revenue  completed and shipped orders only: 24 and 2880

with orders as (
    select distinct
        order_id,
        lower(trim(status)) as status
    from raw_orders
)

select
    count(distinct o.order_id) as all_orders,
    sum(i.quantity * i.unit_price) as all_revenue,
    count(distinct o.order_id) filter (
        where o.status in ('completed', 'shipped')
    ) as counted_orders,
    sum(i.quantity * i.unit_price) filter (
        where o.status in ('completed', 'shipped')
    ) as counted_revenue
from orders as o
join raw_order_items as i
    on i.order_id = o.order_id;
