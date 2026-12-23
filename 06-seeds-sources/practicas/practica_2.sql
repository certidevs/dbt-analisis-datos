-- Práctica 2. Los precios vigentes
--
-- Cuenta cuántos productos tienen su versión vigente en el snapshot
-- `main.precios_productos`. La columna que marca la vigencia es
-- `dbt_valid_to`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 06-seeds-sources/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | vigentes |
-- |---|
-- | 36 |

create or replace temp view mi_resultado as
select 0 as vigentes;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select vigentes from mi_resultado) <> 36;

select * from mi_resultado;
