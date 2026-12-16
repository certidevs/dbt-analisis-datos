select p.pedido_id, cast(p.fecha as date) as fecha, p.canal,
       sum(l.unidades * l.precio * (1 - l.descuento)) as importe
from crudo.pedidos p
join crudo.lineas_pedido l using (pedido_id)
where lower(p.estado) = 'entregado'
group by p.pedido_id, p.fecha, p.canal
