{{config(materialized='table')}}

with fact_reveiw as
(Select * from {{ ref('fact_reviews')}}),

full_moon_date as (select * from {{ ref('seed_full_moon_dates')}} )

Select  r.*,
        case WHEN f.full_moon_date is null then 'Not full moon'
        else 'full moon' End is_full_mmon
from    fact_reveiw r
left join full_moon_date f
on      TO_Date(r.review_date)=DateADD(Day,1,f.full_moon_date)