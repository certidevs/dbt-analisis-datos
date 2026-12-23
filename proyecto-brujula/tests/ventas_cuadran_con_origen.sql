with modelo as (
    select sum(importe) as total from {{ ref('fct_pedidos') }}
),
origen as (
    select sum(l.unidades * l.precio * (1 - l.descuento)) as total
    from {{ source('brujula', 'lineas_pedido') }} as l
    join {{ source('brujula', 'pedidos') }} as p using (pedido_id)
    where lower(p.estado) = 'entregado'
)
select modelo.total as total_modelo, origen.total as total_origen
from modelo, origen
where abs(modelo.total - origen.total) > 0.01
