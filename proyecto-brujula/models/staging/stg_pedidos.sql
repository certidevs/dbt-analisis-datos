select pedido_id, cliente_id, cast(fecha as date) as fecha,
       lower(canal) as canal, lower(estado) as estado
from {{ source('brujula', 'pedidos') }}
