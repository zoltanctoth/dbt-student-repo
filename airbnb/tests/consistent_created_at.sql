select a.listing_id, a.review_date,b.created_at from {{ ref ('fct_reviews') }} a left join {{ref ('dim_listings_cleansed') }} b
on a.listing_id = b.listing_id
 where
a.review_date < b.created_at