WITH mart_full_moon_reviews AS (
    SELECT *
      FROM {{ ref('mart_fullmoon_reviews') }}
)
SELECT is_full_moon, 
       review_sentiment, 
       count(*) AS review_count
  FROM mart_full_moon_reviews
  GROUP BY is_full_moon, review_sentiment
  ORDER BY is_full_moon, review_sentiment