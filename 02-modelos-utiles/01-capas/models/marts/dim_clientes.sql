select cliente_id, nombre, ciudad, fecha_alta, captacion
from {{ ref('stg_clientes') }}
