select producto_id, producto, categoria, precio, coste
from {{ ref('stg_productos') }}
