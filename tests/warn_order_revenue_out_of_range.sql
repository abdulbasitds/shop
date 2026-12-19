-- Rule: order revenue is usually between 0 and 500
{{ config(severity='warn') }}

select order_id, revenue
from {{ ref('fct_orders') }}
where revenue not between 0 and 500
