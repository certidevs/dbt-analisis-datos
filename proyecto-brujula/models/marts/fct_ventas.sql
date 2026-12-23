select
    ventas.pedido_id,
    min(canales.canal) as canal,
    sum(ventas.importe) as importe
from {{ source('brujula', 'ventas') }} as ventas
join {{ ref('dim_canales') }} as canales
    on ventas.canal = canales.canal
group by ventas.pedido_id
