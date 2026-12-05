

{% macro safe_cast_date_time(column_name , formats=['^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.?\d*$' , '^\d{2}/\d{2}/\d{4} \d{2}:\d{2}:\d{2}\.?\d*$']) %}

    CASE
        {% for format in formats %}
            WHEN TRIM({{column_name}}) ~ '{{format}}'
            THEN {{column_name}}
        {% endfor %}
    END

{% endmacro %}