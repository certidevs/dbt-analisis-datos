select cliente_id, nombre, ciudad, cast(fecha_alta as date) as fecha_alta,
       lower(captacion) as captacion
from {{ source('brujula', 'clientes') }}
