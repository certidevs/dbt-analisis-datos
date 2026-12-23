-- Práctica 2. El importe de cada estado
--
-- Calcula el importe de las líneas de pedido de cada estado. El importe de
-- una línea es `unidades * precio * (1 - descuento)`. Une `crudo.pedidos`
-- con `crudo.lineas_pedido` por `pedido_id`.
--
-- Escribe tu consulta dentro del `create or replace temp view mi_resultado` que
-- hay debajo y ejecuta el fichero entero, desde la carpeta del repositorio:
--
--     uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 01-fundamentos/practicas/practica_2.sql
--
-- Al final hay una comprobación: si tu consulta no da el resultado esperado, el
-- fichero para con un error.
--
-- Resultado esperado:
--
-- | estado | importe |
-- |---|---|
-- | Cancelado | 34078.9 |
-- | Devuelto | 45878.75 |
-- | Entregado | 820809.4 |

create or replace temp view mi_resultado as
select 'a' as estado, 0 as importe;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 3
   or (select round(sum(importe), 2) from mi_resultado) <> 900767.05;

select * from mi_resultado;
