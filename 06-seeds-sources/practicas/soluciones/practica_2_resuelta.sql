-- Práctica 2. Los precios vigentes (solución)
--
-- Cuenta cuántos productos tienen su versión vigente en el snapshot
-- `main.precios_productos`. La columna que marca la vigencia es
-- `dbt_valid_to`.
--
-- Resultado esperado:
--
-- | vigentes |
-- |---|
-- | 36 |

create or replace temp view mi_resultado as
select count(*) as vigentes
from main.precios_productos
where dbt_valid_to is null;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select vigentes from mi_resultado) <> 36;

select * from mi_resultado;
