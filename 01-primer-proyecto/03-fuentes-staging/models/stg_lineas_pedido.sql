select linea_id, pedido_id, producto_id, unidades,
       cast(precio as decimal(12, 2)) as precio,
       descuento,
       unidades * precio * (1 - descuento) as importe_linea
from {{ source('tienda', 'lineas_pedido') }}
