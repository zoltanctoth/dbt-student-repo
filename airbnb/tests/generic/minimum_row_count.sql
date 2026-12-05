{% test minimum_row_count(model,minimum_row_count) %}
select count(*) as cnt
from {{model}} 
Having  count(*) < {{minimum_row_count}}
{%endtest%}