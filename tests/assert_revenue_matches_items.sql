-- Rule: order revenue equals the sum of its items, for completed and shipped orders
with fact as (
    select
        order_id,
        sum(revenue) as revenue
    from {{ ref('fct_orders') }}
    group by order_id
),

items as (
    select
        i.order_id,
        sum(i.quantity * i.unit_price) as items_revenue
    from {{ ref('stg_order_items') }} as i
    join {{ ref('stg_orders') }} as o
        on o.order_id = i.order_id
    where o.status in ('completed', 'shipped')
    group by i.order_id
)

select
    coalesce(fact.order_id, items.order_id) as order_id,
    fact.revenue,
    items.items_revenue
from fact
full outer join items
    on items.order_id = fact.order_id
where fact.revenue is distinct from items.items_revenue
