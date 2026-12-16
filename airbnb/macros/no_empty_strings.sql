{% macro no_empty_strings(model) %}
    {% set columns = adapter.get_columns_in_relation(model) %}
    {% set empty_string_columns = [] %}

    {%- for col in columns -%}
        {%- if col.is_string() %}
            {{ col.name }} IS NOT NULL AND {{ col.name }} <> '' AND 
        {%- endif %}
    {%- endfor %}
    TRUE
{% endmacro %}