-- Práctica 1. Los pedidos por estado
--
-- Cuenta cuántos pedidos hay de cada estado. La tabla `crudo.pedidos` la
-- creó `cargar.sql` a partir del CSV de pedidos.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 01-fundamentos/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | estado | pedidos |
-- |---|---|
-- | Cancelado | 230 |
-- | Devuelto | 278 |
-- | Entregado | 5765 |

create or replace temp view mi_resultado as
select 'a' as estado, 0 as pedidos;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 3
   or (select sum(pedidos) from mi_resultado) <> 6273;

select * from mi_resultado;
