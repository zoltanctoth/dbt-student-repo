{% macro learn_logging() %}
    -- {{log('call your dad!', info=True)}} commenting will not work , only ignored by sql but jinja already renders it in first step
    {# log('call your granddad',info=True) #}
{% endmacro %}