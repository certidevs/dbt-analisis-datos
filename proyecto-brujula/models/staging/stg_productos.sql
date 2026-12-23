select producto_id, producto, categoria,
       cast(precio as decimal(12, 2)) as precio,
       cast(coste as decimal(12, 2)) as coste
from {{ source('brujula', 'productos') }}
