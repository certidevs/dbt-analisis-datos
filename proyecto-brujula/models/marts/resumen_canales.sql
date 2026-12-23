{% set canales = dbt_utils.get_column_values(table=ref('fct_pedidos'), column='canal') %}

select cast(date_trunc('month', fecha) as date) as mes
{%- for canal in canales %},
       {{ importe_canal(canal) }} as {{ canal }}
{%- endfor %}
from {{ ref('fct_pedidos') }}
where fecha >= '{{ var("fecha_inicio") }}'
group by mes
order by mes
