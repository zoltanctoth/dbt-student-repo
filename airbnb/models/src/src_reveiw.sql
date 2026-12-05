With RAW_REVIEWS as (
    select * from {{source('airbnb','reveiws')}}
)
Select 
       LISTING_ID,
        DATE AS Review_Date,
        REVIEWER_NAME,
        COMMENTS AS Review_Text,
        SENTIMENT AS Reveiw_Sentiment
from    RAW_REVIEWS