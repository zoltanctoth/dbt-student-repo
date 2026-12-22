With raw_listing as (
    select * from {{source('airbnb','listings')}}
)
Select 
        ID as listing_id  ,
        LISTING_URL,
        NAME listing_name,
        ROOM_TYPE,
        MINIMUM_NIGHTS,
        HOST_ID,
        PRICE as Price_str,
        CREATED_AT,
        UPDATED_AT
from    raw_listing