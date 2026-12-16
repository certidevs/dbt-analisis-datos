{% macro importe(unidades, precio, descuento) -%}
({{ unidades }} * {{ precio }} * (1 - {{ descuento }}))
{%- endmacro %}
