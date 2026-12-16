-- Solución de la práctica 1: las ventas de junio de 2025 por canal.
--
--     duckdb proyecto-brujula/tienda.duckdb -c ".read 01-primer-proyecto/practicas/soluciones/practica_1_resuelta.sql"

select p.canal,
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) as euros
from crudo.pedidos as p
join crudo.lineas_pedido as l using (pedido_id)
where p.estado = 'Entregado'
  and p.fecha >= '2025-06-01' and p.fecha < '2025-07-01'
group by p.canal
order by p.canal;
