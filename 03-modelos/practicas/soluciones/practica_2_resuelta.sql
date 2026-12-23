-- Práctica 2. Clientes por ciudad (solución)
--
-- Las cinco ciudades con más clientes, con su número. Usa la dimensión
-- `main.dim_clientes` y, si empatan, deja delante la ciudad que llega antes
-- en el alfabeto.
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
select ciudad, count(*) as clientes
from main.dim_clientes
group by ciudad
order by clientes desc, ciudad
limit 5;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 5
   or (select sum(clientes) from mi_resultado) <> 870;

select * from mi_resultado;
