{% macro learn_variables() %}

{% set your_name= 'lakshay' %}
{{log ('hello jinja ' ~your_name,info=True ) }}

 {{log ('hello dbt user' ~ var('user_name','NO  USERNAME IS SET!')~'!',info=True ) }}
 {{log ('hello dbt user' ~ var('user_name')~'!',info=True ) }}
{% endmacro %}