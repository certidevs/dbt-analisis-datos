-- Práctica 2. Pedidos por año
--
-- Cuenta los pedidos de cada año con el modelo `main.stg_pedidos`, con las
-- columnas `anio` y `pedidos`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 04-tests-documentacion/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | anio | pedidos |
-- |---|---|
-- | 2024 | 2867 |
-- | 2025 | 3406 |

create or replace temp view mi_resultado as
select 0 as anio, 0 as pedidos;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 2
   or (select sum(pedidos) from mi_resultado) <> 6273;

select * from mi_resultado;
