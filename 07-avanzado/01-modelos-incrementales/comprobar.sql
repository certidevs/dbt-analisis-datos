-- Comprueba qué ha entrado en la tabla incremental y si falta algún pedido.
with ultima as (select max(cargado_en) as hora from main.fct_pedidos)
select count(*) as en_la_tabla,
       count(*) filter (where cargado_en = hora) as de_la_ultima_carga,
       (select count(*) from crudo.pedidos where lower(estado) = 'entregado') as entregados
from main.fct_pedidos, ultima;

select pedido_id from crudo.pedidos
where lower(estado) = 'entregado'
  and pedido_id not in (select pedido_id from main.fct_pedidos);
