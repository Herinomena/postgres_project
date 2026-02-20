{% macro get_fiscal_year(date_column) %}
    CASE 
        WHEN EXTRACT(MONTH FROM {{ date_column }}) >= 7 
        THEN EXTRACT(YEAR FROM {{ date_column }}) + 1
        ELSE EXTRACT(YEAR FROM {{ date_column }})
    END
{% endmacro %}

{% macro clean_amount(column_name) %}
    COALESCE({{ column_name }}::DECIMAL(10,2), 0)
{% endmacro %}
