select p.pedido_id, p.fecha, p.canal, sum(l.importe_linea) as importe
from {{ ref('stg_pedidos') }} p
join {{ ref('stg_lineas_pedido') }} l using (pedido_id)
where p.estado = 'entregado'
group by p.pedido_id, p.fecha, p.canal
