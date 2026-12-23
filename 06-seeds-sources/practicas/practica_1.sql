-- Práctica 1. Ventas digitales y presenciales
--
-- Reúne las ventas por `es_digital` del modelo
-- `main.ventas_con_tipo_canal`, que cruza la fuente con el seed, y devuelve
-- el número de líneas y el importe de cada grupo.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 06-seeds-sources/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | es_digital | lineas | importe |
-- |---|---|---|
-- | false | 1831 | 123631.32 |
-- | true | 10807 | 743057.15 |

create or replace temp view mi_resultado as
select false as es_digital, 0 as lineas, 0 as importe;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 2
   or (select sum(lineas) from mi_resultado) <> 12638;

select * from mi_resultado;
