-- Práctica 2. Clientes por ciudad
--
-- Las cinco ciudades con más clientes, con su número. Usa la dimensión
-- `main.dim_clientes` y, si empatan, deja delante la ciudad que llega antes
-- en el alfabeto.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 03-modelos/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | ciudad | clientes |
-- |---|---|
-- | Madrid | 282 |
-- | Barcelona | 259 |
-- | Valencia | 120 |
-- | Sevilla | 111 |
-- | Bilbao | 98 |

create or replace temp view mi_resultado as
select 'a' as ciudad, 0 as clientes;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 5
   or (select sum(clientes) from mi_resultado) <> 870;

select * from mi_resultado;
