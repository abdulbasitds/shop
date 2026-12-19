-- One row per order date with the total revenue and order count for that day.
select
    order_date,
    count(order_id) as order_count,
    sum(revenue) as revenue
from {{ ref('fct_orders') }}
group by order_date
