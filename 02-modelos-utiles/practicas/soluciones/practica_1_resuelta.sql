-- Solución de la práctica 1: las ventas mensuales de 2025 desde el modelo.
--
--     duckdb proyecto-brujula/tienda.duckdb -c ".read 02-modelos-utiles/practicas/soluciones/practica_1_resuelta.sql"

select cast(date_trunc('month', fecha) as date) as mes,
       round(sum(importe), 2) as euros
from main.fct_pedidos
where year(fecha) = 2025
group by mes
order by mes;
