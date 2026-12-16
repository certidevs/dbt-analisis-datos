select s.precio as stg_productos, d.precio as dim_productos
from main.stg_productos as s
join main.dim_productos as d using (producto_id)
where producto_id = 101
