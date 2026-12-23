{{ config(materialized='table') }}

select pedido_id, canal, fecha, importe
from {{ source('brujula', 'ventas') }}
{% if target.name == 'ci' %}
where importe >= 0
{% elif target.name == 'dev' %}
where cast(fecha as date) >= '2025-01-01'
{% endif %}
order by cast(fecha as date), pedido_id
