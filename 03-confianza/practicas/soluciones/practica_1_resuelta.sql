-- Solución de la práctica 1: el precio y el coste vigentes de un producto.
--
--     duckdb proyecto-brujula/tienda.duckdb -c ".read 03-confianza/practicas/soluciones/practica_1_resuelta.sql"

select precio, coste
from main.precios_productos
where producto_id = 101
  and dbt_valid_to is null;
