-- Práctica 1. El calendario (solución)
--
-- Revisa el modelo `main.dim_fechas` antes de publicarlo: cuántos días
-- cubre y qué día es el primero y el último.
--
-- Resultado esperado:
--
-- | dias | primero | ultimo |
-- |---|---|---|
-- | 731 | 2024-01-01 | 2025-12-31 |

create or replace temp view mi_resultado as
select count(*) as dias,
       min(fecha) as primero,
       max(fecha) as ultimo
from main.dim_fechas;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select dias from mi_resultado) <> 731;

select * from mi_resultado;
