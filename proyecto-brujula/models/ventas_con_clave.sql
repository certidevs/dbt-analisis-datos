select
    {{ dbt_utils.generate_surrogate_key(['pedido_id', 'fecha', 'producto']) }} as venta_key,
    pedido_id,
    fecha,
    canal,
    categoria,
    producto,
    importe
from {{ source('brujula', 'ventas') }}
