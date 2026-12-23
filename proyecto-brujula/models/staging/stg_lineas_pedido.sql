select linea_id, pedido_id, producto_id, unidades,
       cast(precio as decimal(12, 2)) as precio,
       descuento,
       {{ importe('unidades', 'precio', 'descuento') }} as importe_linea
from {{ source('brujula', 'lineas_pedido') }}
