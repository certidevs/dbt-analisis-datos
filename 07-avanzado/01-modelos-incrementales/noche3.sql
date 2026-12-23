-- Tercera noche: entran los pedidos que quedan de diciembre.
insert into crudo.pedidos
select * from crudo.pedidos_noches where fecha >= '2025-12-26';
