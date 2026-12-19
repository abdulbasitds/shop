-- Run it: dbt show --select check_order_revenue --limit 30
with items as (
  select order_id, sum(quantity * unit_price) as items
  from {{ ref('stg_order_items') }}
  group by order_id
)

select
  f.order_id,
  f.revenue,
  i.items,
  f.revenue - i.items as extra
from {{ ref('fct_orders') }} f
join items i on i.order_id = f.order_id
order by f.order_id
