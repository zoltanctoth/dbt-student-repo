with raw_hosts as (
select * from {{ source ('airbnb','hosts')}}
)
select CREATED_AT,
ID as host_id,
NAME as host_name,
IS_SUPERHOST,
UPDATED_AT
from raw_hosts