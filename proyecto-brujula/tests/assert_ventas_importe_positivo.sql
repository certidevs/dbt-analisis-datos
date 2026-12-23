-- Verifica que ninguna línea de venta tenga un importe negativo

select
    linea_id,
    unidades,
    precio,
    descuento
from {{ source('brujula', 'lineas_pedido') }}
where unidades * precio * (1 - descuento) < 0
