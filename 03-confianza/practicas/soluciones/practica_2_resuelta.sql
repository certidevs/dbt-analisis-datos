-- Solución de la práctica 2: los devueltos por canal.
--
--     duckdb proyecto-brujula/tienda.duckdb -c ".read 03-confianza/practicas/soluciones/practica_2_resuelta.sql"

select canal, count(*) as devueltos
from crudo.pedidos
where estado = 'Devuelto'
group by canal
order by canal;
