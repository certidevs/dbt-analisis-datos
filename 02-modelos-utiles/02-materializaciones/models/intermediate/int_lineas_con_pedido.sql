{{ config(materialized='ephemeral') }}

select l.linea_id, l.pedido_id, p.cliente_id, p.fecha, p.canal, p.estado,
       l.producto_id, l.unidades, l.importe_linea
from {{ ref('stg_lineas_pedido') }} as l
join {{ ref('stg_pedidos') }} as p using (pedido_id)
