-- Práctica 2. Las tablas en crudo
--
-- Lista los nombres de las tablas del esquema `crudo`, en orden alfabético,
-- con la columna `table_name`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 02-instalacion-entorno/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | table_name |
-- |---|
-- | clientes |
-- | lineas_pedido |
-- | opiniones |
-- | pedidos |
-- | productos |
-- | ventas |

create or replace temp view mi_resultado as
select 'a' as table_name;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 6
   or (select min(table_name) from mi_resultado) <> 'clientes'
   or (select max(table_name) from mi_resultado) <> 'ventas';

select * from mi_resultado;
