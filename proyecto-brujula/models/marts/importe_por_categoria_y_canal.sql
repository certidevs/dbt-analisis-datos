select
    categoria,
    {{ dbt_utils.pivot(
        'canal',
        dbt_utils.get_column_values(ref('ventas_con_clave'), 'canal'),
        agg='sum',
        then_value='importe',
        else_value='0'
    ) }}
from {{ ref('ventas_con_clave') }}
group by categoria
order by categoria
