{{config(materialized='incremental',
on_schema_change='fail'
)}}

with src_reveiw as (select * from {{ref('src_reveiw')}})

select {{ dbt_utils.generate_surrogate_key(['LISTING_ID','REVIEW_DATE','REVIEWER_NAME']) }} AS REVIEW_ID,
* from src_reveiw 
where review_text is not null
{% if is_incremental()%}
and review_date>(select MAx(review_date) from {{this}})
{%endif%}