{% macro importe_canal(canal) -%}
round(sum(case when canal = '{{ canal }}' then importe end), 0)
{%- endmacro %}
