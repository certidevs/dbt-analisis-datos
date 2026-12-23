-- Práctica 1. El modelo incremental
--
-- Comprueba el modelo incremental `main.fct_pedidos`: cuántos pedidos hay y
-- cuánto facturan en total.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 07-avanzado/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | pedidos | importe |
-- |---|---|
-- | 5765 | 820809.4 |

create or replace temp view mi_resultado as
select 0 as pedidos, 0 as importe;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select pedidos from mi_resultado) <> 5765;

select * from mi_resultado;
