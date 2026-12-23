{{ config(materialized='table') }}

select
    ventas.pedido_id,
    ventas.fecha,
    ventas.canal,
    ventas.importe,
    mapa.es_digital
from {{ source('brujula', 'ventas') }} as ventas
left join {{ ref('mapa_canales') }} as mapa
    on ventas.canal = mapa.canal
