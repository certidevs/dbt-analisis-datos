with limites as (
    select min(fecha) as primera, max(fecha) as ultima
    from {{ ref('stg_pedidos') }}
)
select cast(dia as date) as fecha, year(dia) as anio, month(dia) as mes
from limites, generate_series(primera, ultima, interval 1 day) as t(dia)
