-- Práctica 2. Las tablas en crudo (solución)
--
-- Lista los nombres de las tablas del esquema `crudo`, en orden alfabético,
-- con la columna `table_name`.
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
select table_name
from information_schema.tables
where table_schema = 'crudo'
order by table_name;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 6
   or (select min(table_name) from mi_resultado) <> 'clientes'
   or (select max(table_name) from mi_resultado) <> 'ventas';

select * from mi_resultado;
