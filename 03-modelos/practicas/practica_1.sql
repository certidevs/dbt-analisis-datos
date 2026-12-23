-- Práctica 1. El importe por estado, con los modelos
--
-- Repite el cálculo del importe por estado, pero con los modelos del
-- proyecto: `main.stg_pedidos` y `main.stg_lineas_pedido`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 03-modelos/practicas/practica_1.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | estado | importe |
-- |---|---|
-- | cancelado | 34078.9 |
-- | devuelto | 45878.75 |
-- | entregado | 820809.4 |

create or replace temp view mi_resultado as
select 'a' as estado, 0 as importe;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 3
   or (select round(sum(importe), 2) from mi_resultado) <> 900767.05;

select * from mi_resultado;
