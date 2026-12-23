-- Práctica 2. El importe de cada estado (solución)
--
-- Calcula el importe de las líneas de pedido de cada estado. El importe de
-- una línea es `unidades * precio * (1 - descuento)`. Une `crudo.pedidos`
-- con `crudo.lineas_pedido` por `pedido_id`.
--
-- Resultado esperado:
--
-- | estado | importe |
-- |---|---|
-- | Cancelado | 34078.9 |
-- | Devuelto | 45878.75 |
-- | Entregado | 820809.4 |

create or replace temp view mi_resultado as
select p.estado,
       round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) as importe
from crudo.pedidos as p
join crudo.lineas_pedido as l using (pedido_id)
group by p.estado
order by p.estado;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 3
   or (select round(sum(importe), 2) from mi_resultado) <> 900767.05;

select * from mi_resultado;
