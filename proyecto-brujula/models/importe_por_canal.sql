{% set canales = ['App', 'Tienda', 'Web'] %}

select
    {% for canal in canales %}
    sum(case when canal = '{{ canal }}' then importe else 0 end) as {{ canal | lower }}_importe
    {{ ',' if not loop.last }}
    {% endfor %}
from {{ source('brujula', 'ventas') }}
