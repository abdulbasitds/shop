select
  i.order_item_id,
  i.order_id,
  i.product_id,
  o.customer_id,
  o.order_date,
  i.quantity,
  i.unit_price,
  i.quantity * i.unit_price as line_revenue
from {{ ref('stg_order_items') }} i
join {{ ref('stg_orders') }} o on o.order_id = i.order_id
where o.status in ('completed', 'shipped')
