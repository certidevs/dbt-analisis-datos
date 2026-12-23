-- Práctica 1. El resumen por canal (solución)
--
-- Suma las columnas de canal del modelo `main.resumen_canales` y devuelve
-- una sola fila con `app`, `tienda` y `web`.
--
-- Resultado esperado:
--
-- | app | tienda | web |
-- |---|---|---|
-- | 128857 | 63220 | 251397 |

create or replace temp view mi_resultado as
select round(sum(app), 0) as app,
       round(sum(tienda), 0) as tienda,
       round(sum(web), 0) as web
from main.resumen_canales;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select web from mi_resultado) <> 251397;

select * from mi_resultado;
