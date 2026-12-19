-- Run it after an incremental build and after a full refresh. The numbers must match.
select
    count(*) as orders,
    count(distinct order_id) as order_ids,
    cast(sum(revenue) as integer) as revenue,
    count(*) filter (where order_id = 1034) as late_order
from {{ ref('fct_orders') }}
