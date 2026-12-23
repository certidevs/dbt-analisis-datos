{% macro publicar(color) %}
    {% set vistas %}
        BEGIN TRANSACTION;
        CREATE SCHEMA IF NOT EXISTS analytics;
        {% for modelo in graph.nodes.values() if modelo.resource_type == 'model' and modelo.fqn[1] == 'marts' %}
        CREATE OR REPLACE VIEW analytics.{{ modelo.alias }} AS SELECT * FROM {{ color }}.{{ modelo.alias }};
        {% endfor %}
        COMMIT;
    {% endset %}
    {% do run_query(vistas) %}
    {{ log('analytics lee ahora de ' ~ color, info=True) }}
{% endmacro %}
