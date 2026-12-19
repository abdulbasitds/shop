{{ config(materialized='incremental', unique_key='order_id') }}

with order_revenue as (
  select
    order_id,
    sum(quantity * unit_price) as revenue
  from {{ ref('stg_order_items') }}
  group by order_id
)

select
  o.order_id,
  o.customer_id,
  o.order_date,
  r.revenue
from {{ ref('stg_orders') }} o
join order_revenue r on r.order_id = o.order_id
join {{ ref('stg_order_items') }} i
  on i.order_id = o.order_id
where o.status in ('completed', 'shipped')
{% if is_incremental() %}
  -- reload the last 3 days, so late orders are picked up
  and o.order_date >= (select max(order_date) - interval 3 day from {{ this }})
{% endif %}
