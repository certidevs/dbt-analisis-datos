insert into crudo.pedidos
select * from crudo.pedidos_noches where fecha >= '2025-12-22' and fecha < '2025-12-26';
update crudo.pedidos set estado = 'Entregado' where pedido_id = 56122;
