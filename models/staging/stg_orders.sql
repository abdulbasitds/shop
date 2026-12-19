select
    order_id,
    customer_id,
    cast(order_date as date) as order_date,
    lower(trim(status)) as status
from {{ source('raw', 'raw_orders') }}
qualify row_number() over (partition by order_id order by order_id) = 1
