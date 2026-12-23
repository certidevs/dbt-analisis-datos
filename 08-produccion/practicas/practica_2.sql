-- Práctica 2. El reparto por canal
--
-- Comprueba que el reparto de `main.resumen_por_canal` cuadra: cuántos
-- canales hay y cuánto suman sus porcentajes.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 08-produccion/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | canales | total |
-- |---|---|
-- | 3 | 100 |

create or replace temp view mi_resultado as
select 0 as canales, 0 as total;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select canales from mi_resultado) <> 3
   or (select total from mi_resultado) <> 100;

select * from mi_resultado;
