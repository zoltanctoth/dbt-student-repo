-- tests/consistent_created_at.sql
SELECT *
FROM {{ ref('dim_listings_cleaned') }} AS dlc
INNER JOIN {{ ref('fct_reviews') }} AS fct
    USING (listing_id)
WHERE fct.review_date <= dlc.created_at