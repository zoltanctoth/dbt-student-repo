{% macro select_positive_value(model,column) %}
Select * from {{ model }}
where {{ column }}>0
{%endmacro%}