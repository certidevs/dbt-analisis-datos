select pedido_id, fecha, canal, importe
from {{ source('brujula', 'ventas') }}
where cast(fecha as date) >= cast('{{ var("fecha_desde", "2024-01-01") }}' as date)
