{{
    config(
        materialized= 'table',
    )
}}

with src_hosts as 
( select * from {{ref ('src_hosts') }})
select CREATED_AT,
host_id,
nvl(host_name,'Anonymous') as host_name,
IS_SUPERHOST,
UPDATED_AT
from src_hosts