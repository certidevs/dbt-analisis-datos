select cliente_id, nombre, ciudad, cast(fecha_alta as date) as fecha_alta,
       captacion
from {{ source('tienda', 'clientes') }}
