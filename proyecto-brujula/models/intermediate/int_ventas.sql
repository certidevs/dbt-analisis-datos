select
    p.pedido_id,
    p.fecha,
    p.canal,
    l.linea_id,
    l.importe_linea
from {{ ref('stg_pedidos') }} as p
join {{ ref('stg_lineas_pedido') }} as l using (pedido_id)
