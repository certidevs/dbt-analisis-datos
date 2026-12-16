-- Solución de la práctica 2: los clientes de cada ciudad.
--
--     duckdb proyecto-brujula/tienda.duckdb -c ".read 01-primer-proyecto/practicas/soluciones/practica_2_resuelta.sql"

select ciudad, count(*) as clientes
from crudo.clientes
group by ciudad
order by clientes desc, ciudad;
