{% macro importe_seguro(campo, tipo='DOUBLE') %}
    {{ return(adapter.dispatch('importe_seguro', 'tienda')(campo, tipo)) }}
{% endmacro %}

{% macro default__importe_seguro(campo, tipo) %}
    cast({{ campo }} as {{ tipo }})
{% endmacro %}

{% macro duckdb__importe_seguro(campo, tipo) %}
    try_cast({{ campo }} as {{ tipo }})
{% endmacro %}
