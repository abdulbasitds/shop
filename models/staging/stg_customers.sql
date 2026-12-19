select
    customer_id,
    md5(lower(trim(email))) as email_hash
from {{ source('raw', 'raw_customers') }}
