/* checks that there is no review date that is submitted before its listing was created*/

SELECT fr.*,
    lc.created_at
FROM {{ ref('dim_listings_cleansed') }} AS lc
LEFT JOIN {{ ref('fct_reviews')}} as fr 
ON lc.listing_id = fr.listing_id
WHERE 
fr.review_date <= lc.created_at