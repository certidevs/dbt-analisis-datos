select
    cast(canal as varchar) as canal,
    cast(case when canal = 'Tienda' then 'presencial' else 'digital' end as varchar) as tipo_canal
from (
    select distinct canal
    from {{ source('brujula', 'ventas') }}
)
