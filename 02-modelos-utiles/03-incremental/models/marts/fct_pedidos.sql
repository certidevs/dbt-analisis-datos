{{ config(materialized='incremental', unique_key='pedido_id') }}

select pedido_id, cliente_id, fecha, canal, sum(importe_linea) as importe,
       current_timestamp as cargado_en
from {{ ref('int_lineas_con_pedido') }}
where estado = 'entregado'
{% if is_incremental() %}
  and fecha >= (select max(fecha) from {{ this }}) - interval 7 day
{% endif %}
group by pedido_id, cliente_id, fecha, canal
