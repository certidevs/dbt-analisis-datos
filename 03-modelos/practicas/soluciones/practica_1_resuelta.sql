-- Práctica 1. El importe por estado, con los modelos (solución)
--
-- Repite el cálculo del importe por estado, pero con los modelos del
-- proyecto: `main.stg_pedidos` y `main.stg_lineas_pedido`.
--
-- Resultado esperado:
--
-- | estado | importe |
-- |---|---|
-- | cancelado | 34078.9 |
-- | devuelto | 45878.75 |
-- | entregado | 820809.4 |

create or replace temp view mi_resultado as
select p.estado,
       round(sum(l.importe_linea), 2) as importe
from main.stg_pedidos as p
join main.stg_lineas_pedido as l using (pedido_id)
group by p.estado
order by p.estado;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 3
   or (select round(sum(importe), 2) from mi_resultado) <> 900767.05;

select * from mi_resultado;
