SELECT
    fct_reviews.*,
    dim_listings_cleansed.created_at
FROM {{ ref('fct_reviews') }} fct_reviews
LEFT JOIN {{ ref('dim_listings_cleansed') }} dim_listings_cleansed ON fct_reviews.listing_id = dim_listings_cleansed.listing_id
WHERE
    fct_reviews.review_date <= dim_listings_cleansed.created_at
LIMIT 10