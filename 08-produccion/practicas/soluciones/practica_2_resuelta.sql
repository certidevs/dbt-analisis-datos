-- Práctica 2. El reparto por canal (solución)
--
-- Comprueba que el reparto de `main.resumen_por_canal` cuadra: cuántos
-- canales hay y cuánto suman sus porcentajes.
--
-- Resultado esperado:
--
-- | canales | total |
-- |---|---|
-- | 3 | 100 |

create or replace temp view mi_resultado as
select count(*) as canales,
       round(sum(porcentaje), 2) as total
from main.resumen_por_canal;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select canales from mi_resultado) <> 3
   or (select total from mi_resultado) <> 100;

select * from mi_resultado;
