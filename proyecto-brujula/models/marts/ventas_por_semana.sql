select
    {{ dbt_date.iso_week_start("cast(fecha as date)") }} as inicio_semana,
    {{ dbt_date.iso_week_of_year("cast(fecha as date)") }} as numero_semana,
    {{ dbt_date.iso_week_end("cast(fecha as date)") }} as fin_semana,
    count(*) as lineas,
    round(sum(importe), 2) as importe_total
from {{ ref('ventas_con_clave') }}
group by 1, 2, 3
order by 1
