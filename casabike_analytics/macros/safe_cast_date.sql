

{% macro safe_cast_date(column_name , formats= ['^\d{4}-\d{2}-\d{2}$' , '\d{2}/\d{2}/\d{4}']) %}

    CASE
        WHEN
            {% for format in formats %}
                TRIM({{column_name}}) ~ '{{format}}' {% if not loop.last %} OR {% endif %}
            {% endfor %}
        THEN {{column_name}}
    END 
    
{% endmacro %}