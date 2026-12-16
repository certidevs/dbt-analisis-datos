select pedido_id, cliente_id, fecha, canal, sum(importe_linea) as importe
from {{ ref('int_lineas_con_pedido') }}
where estado = 'entregado'
group by pedido_id, cliente_id, fecha, canal
