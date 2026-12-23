-- Práctica 1. Cuánto hay cargado (solución)
--
-- Devuelve una sola fila con tres cifras: cuántas filas hay en
-- `crudo.pedidos`, en `crudo.lineas_pedido` y en `crudo.ventas`.
--
-- Resultado esperado:
--
-- | pedidos | lineas | ventas |
-- |---|---|---|
-- | 6273 | 13109 | 12638 |

create or replace temp view mi_resultado as
select (select count(*) from crudo.pedidos) as pedidos,
       (select count(*) from crudo.lineas_pedido) as lineas,
       (select count(*) from crudo.ventas) as ventas;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select pedidos from mi_resultado) <> 6273
   or (select lineas from mi_resultado) <> 13109;

select * from mi_resultado;
