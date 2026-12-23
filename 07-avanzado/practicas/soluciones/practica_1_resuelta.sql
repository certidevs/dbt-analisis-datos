-- Práctica 1. El modelo incremental (solución)
--
-- Comprueba el modelo incremental `main.fct_pedidos`: cuántos pedidos hay y
-- cuánto facturan en total.
--
-- Resultado esperado:
--
-- | pedidos | importe |
-- |---|---|
-- | 5765 | 820809.4 |

create or replace temp view mi_resultado as
select count(*) as pedidos,
       round(sum(importe), 2) as importe
from main.fct_pedidos;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select pedidos from mi_resultado) <> 5765;

select * from mi_resultado;
