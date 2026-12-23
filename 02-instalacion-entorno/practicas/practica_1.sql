-- Práctica 1. Cuánto hay cargado
--
-- Devuelve una sola fila con tres cifras: cuántas filas hay en
-- `crudo.pedidos`, en `crudo.lineas_pedido` y en `crudo.ventas`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 02-instalacion-entorno/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | pedidos | lineas | ventas |
-- |---|---|---|
-- | 6273 | 13109 | 12638 |

create or replace temp view mi_resultado as
select 0 as pedidos, 0 as lineas, 0 as ventas;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select pedidos from mi_resultado) <> 6273
   or (select lineas from mi_resultado) <> 13109;

select * from mi_resultado;
