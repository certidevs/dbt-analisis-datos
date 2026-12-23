select
    pedido_id,
    canal,
    {{ importe_seguro('importe') }} as importe_numerico
from {{ source('brujula', 'ventas') }}
