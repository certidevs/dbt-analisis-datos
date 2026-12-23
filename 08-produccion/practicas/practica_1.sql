-- Práctica 1. El calendario
--
-- Revisa el modelo `main.dim_fechas` antes de publicarlo: cuántos días
-- cubre y qué día es el primero y el último.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 08-produccion/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | dias | primero | ultimo |
-- |---|---|---|
-- | 731 | 2024-01-01 | 2025-12-31 |

create or replace temp view mi_resultado as
select 0 as dias, null as primero, null as ultimo;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select dias from mi_resultado) <> 731;

select * from mi_resultado;
