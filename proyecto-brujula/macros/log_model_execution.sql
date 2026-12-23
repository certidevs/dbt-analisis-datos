{% macro log_model_execution(evento, modelo) %}
    insert into {{ target.schema }}.hook_log (momento, evento, detalle)
    values (current_timestamp, '{{ evento }}', '{{ modelo }}')
{% endmacro %}
