-- Verifica que no hay ventas con fecha futura

select
    pedido_id,
    fecha
from {{ ref('stg_pedidos') }}
where cast(fecha as date) > current_date
