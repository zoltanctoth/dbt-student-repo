{{ config(
    materialized='view',
    event_time='created_at',
) }}
with src_listings as (
    SELECT *
      FROM {{ ref('src_listings') }}
)
SELECT LISTING_ID, 
       LISTING_NAME, 
       ROOM_TYPE, 
       CASE WHEN minimum_nights = 0 THEN 1 
            ELSE minimum_nights 
       END AS minimum_nights,
       HOST_ID, 
       REPLACE(price_str, '$') :: NUMBER(10,2) AS PRICE,
       PRICE_STR, 
       CREATED_AT, 
       UPDATED_AT
  FROM src_listings