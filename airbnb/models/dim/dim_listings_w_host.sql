with l as
(

Select * from {{ref('dim_listings_cleansed')}}

),
h AS(

    Select * from {{ref('dim_host_cleansed', v=2)}}
)

SELECT
        l.LISTING_ID,
        l.LISTING_URL,
        l.LISTING_NAME,
        l.ROOM_TYPE,
        l.MINIMUM_NIGHTS,
        l.HOST_ID,
        l.PRICE_STR,
        l.CREATED_AT,
        h.host_Name,
        h.IS_SUPERHOST as Host_is_Superhost,
        GREATEST(l.UPDATED_AT,h.HOST_UPDATED_AT) UPDATED_AT
FROM    l 
LEFT JOIN h
ON      l.host_id=h.host_Id