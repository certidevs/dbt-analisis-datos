select
    canal,
    pedidos,
    ventas,
    round(ventas / nullif(sum(ventas) over (), 0) * 100, 2) as porcentaje
from {{ ref('ventas_por_canal') }}
