-- Práctica 2. El importe por canal
--
-- Consulta el modelo `main.importe_por_canal`, el que escribe el bucle
-- Jinja. Devuelve su importe de `web`, redondeado a dos decimales, con la
-- columna `web_importe`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 05-macros-jinja/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | web_importe |
-- |---|
-- | 489197.55 |

create or replace temp view mi_resultado as
select 0 as web_importe;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select web_importe from mi_resultado) <> 489197.55;

select * from mi_resultado;
