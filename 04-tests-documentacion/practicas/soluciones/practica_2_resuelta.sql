-- Práctica 2. Pedidos por año (solución)
--
-- Cuenta los pedidos de cada año con el modelo `main.stg_pedidos`, con las
-- columnas `anio` y `pedidos`.
--
-- Resultado esperado:
--
-- | anio | pedidos |
-- |---|---|
-- | 2024 | 2867 |
-- | 2025 | 3406 |

create or replace temp view mi_resultado as
select year(fecha) as anio, count(*) as pedidos
from main.stg_pedidos
group by anio
order by anio;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 2
   or (select sum(pedidos) from mi_resultado) <> 6273;

select * from mi_resultado;
