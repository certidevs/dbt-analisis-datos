-- Primera noche: la tabla se construye entera y llegan los pedidos hasta el 21.
-- El pedido 56122 llega todavía en tránsito, así que no cuenta como entregado.
create table crudo.pedidos_noches as
select * from crudo.pedidos where fecha >= '2025-12-19';

delete from crudo.pedidos where fecha >= '2025-12-19';

update crudo.pedidos_noches set estado = 'En tránsito' where pedido_id = 56122;

insert into crudo.pedidos
select * from crudo.pedidos_noches where fecha < '2025-12-22';
