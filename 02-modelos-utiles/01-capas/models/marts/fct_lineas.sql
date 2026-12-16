select linea_id, pedido_id, cliente_id, producto_id, fecha, canal, estado,
       unidades, importe_linea
from {{ ref('int_lineas_con_pedido') }}
