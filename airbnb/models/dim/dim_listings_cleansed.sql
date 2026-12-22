{{config (

        materialized='view'
)}}

with src_listing
as(Select * from {{ref('src_listing')}})

Select 
        LISTING_ID,
        LISTING_URL,
        LISTING_NAME,
        ROOM_TYPE,
        CASE WHEN MINIMUM_NIGHTS =0 THEN 1
        ELSE MINIMUM_NIGHTS
        END MINIMUM_NIGHTS,
        HOST_ID,
        REPLACE(price_str,'$')::NUMBER(10,2)
        AS PRICE_STR,
        CREATED_AT,
        UPDATED_AT,
        GETDATE() SYSTEM_DATES
FROM   src_listing 