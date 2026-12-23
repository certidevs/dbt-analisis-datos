-- Práctica 1. Una prueba singular
--
-- Escribe la consulta de una prueba singular que devuelva las líneas de
-- pedido con importe negativo. Con estos datos la prueba pasa, así que tu
-- consulta debe devolver cero filas.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 04-tests-documentacion/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- Cero filas. Si tu consulta devuelve filas, la condición del `where` está
-- al revés.

create or replace temp view mi_resultado as
select 0 as linea_id;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 0;

select * from mi_resultado;
