-- Solución de la práctica 2: las dos combinaciones que más venden.
--
--     duckdb proyecto-brujula/tienda.duckdb -c ".read 02-modelos-utiles/practicas/soluciones/practica_2_resuelta.sql"

select f.canal, c.ciudad, p.categoria,
       round(sum(f.importe_linea), 2) as ventas
from main.fct_lineas as f
join main.dim_clientes as c using (cliente_id)
join main.dim_productos as p using (producto_id)
where f.estado = 'entregado'
group by f.canal, c.ciudad, p.categoria
order by ventas desc
limit 2;
