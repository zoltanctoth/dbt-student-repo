
with raw_host as(select * from {{source('airbnb','hosts')}})

SELECT
    ID As Host_id,
    NAME  as  Host_Name,
    CASE
    WHEN IS_SUPERHOST = 't' THEN 'Yes'    ELSE 'No' 
    END AS IS_SUPERHOST,
    CREATED_AT As Host_Created_at,
    UPDATED_AT as Host_Updated_at
from raw_host