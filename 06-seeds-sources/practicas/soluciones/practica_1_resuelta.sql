-- Práctica 1. Ventas digitales y presenciales (solución)
--
-- Reúne las ventas por `es_digital` del modelo
-- `main.ventas_con_tipo_canal`, que cruza la fuente con el seed, y devuelve
-- el número de líneas y el importe de cada grupo.
--
-- Resultado esperado:
--
-- | es_digital | lineas | importe |
-- |---|---|---|
-- | false | 1831 | 123631.32 |
-- | true | 10807 | 743057.15 |

create or replace temp view mi_resultado as
select es_digital,
       count(*) as lineas,
       round(sum(importe), 2) as importe
from main.ventas_con_tipo_canal
group by es_digital
order by es_digital;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 2
   or (select sum(lineas) from mi_resultado) <> 12638;

select * from mi_resultado;
