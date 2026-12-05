
{{config (

        materialized='view'
        
)}}

With src_host AS
(select * from {{ref('src_Host')}})
SELECT
        HOST_IDXXXXX,
       NVL(HOST_NAME,'anonymous') HOST_NAME,
        IS_SUPERHOST,
        HOST_CREATED_AT,
        HOST_UPDATED_AT
FROM    src_Host        