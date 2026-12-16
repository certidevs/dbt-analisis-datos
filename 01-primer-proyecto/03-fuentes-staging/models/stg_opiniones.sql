select pedido_id, cast(puntuacion as integer) as valoracion
from {{ source('tienda', 'opiniones') }}
