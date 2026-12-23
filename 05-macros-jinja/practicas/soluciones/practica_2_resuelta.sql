-- Práctica 2. El importe por canal (solución)
--
-- Consulta el modelo `main.importe_por_canal`, el que escribe el bucle
-- Jinja. Devuelve su importe de `web`, redondeado a dos decimales, con la
-- columna `web_importe`.
--
-- Resultado esperado:
--
-- | web_importe |
-- |---|
-- | 489197.55 |

create or replace temp view mi_resultado as
select round(web_importe, 2) as web_importe
from main.importe_por_canal;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 2 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 1
   or (select web_importe from mi_resultado) <> 489197.55;

select * from mi_resultado;
