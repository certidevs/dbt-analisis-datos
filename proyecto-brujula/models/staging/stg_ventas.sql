select
    pedido_id,
    fecha,
    canal,
    categoria,
    producto,
    importe,
    unidades,
    precio,
    descuento
from {{ source('brujula', 'ventas') }}
