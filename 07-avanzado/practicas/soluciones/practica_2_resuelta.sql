-- Práctica 2. Lo que entró en diciembre (solución)
--
-- Cuenta los pedidos entregados de diciembre de 2025 en `main.fct_pedidos`,
-- con su importe total.
--
-- Resultado esperado:
--
-- | pedidos | importe |
-- |---|---|
-- | 329 | 44908.7 |

create or replace temp view mi_resultado as
select count(*) as pedidos,
       round(sum(importe), 2) as importe
from main.fct_pedidos
where fecha >= '2025-12-01';

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select pedidos from mi_resultado) <> 329;

select * from mi_resultado;
