-- Práctica 1. El resumen por canal
--
-- Suma las columnas de canal del modelo `main.resumen_canales` y devuelve
-- una sola fila con `app`, `tienda` y `web`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 05-macros-jinja/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | app | tienda | web |
-- |---|---|---|
-- | 128857 | 63220 | 251397 |

create or replace temp view mi_resultado as
select 0 as app, 0 as tienda, 0 as web;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select web from mi_resultado) <> 251397;

select * from mi_resultado;
