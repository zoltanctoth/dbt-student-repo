Select l.* 
from {{ ref('dim_listings_cleansed')}} l
Join {{ ref('fact_reviews')}} f
on f.LISTING_ID=l.LISTING_ID
where l.CREATED_AT >f.REVIEW_DATE

limit 10 