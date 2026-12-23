-- Práctica 1. Una prueba singular (solución)
--
-- Escribe la consulta de una prueba singular que devuelva las líneas de
-- pedido con importe negativo. Con estos datos la prueba pasa, así que tu
-- consulta debe devolver cero filas.
--
-- Resultado esperado:
--
-- Cero filas. Si tu consulta devuelve filas, la condición del `where` está
-- al revés.

create or replace temp view mi_resultado as
select linea_id
from crudo.lineas_pedido
where unidades * precio * (1 - descuento) < 0;

-- Comprobación: para con un error si el resultado no es el esperado.
select error('La práctica 1 no cuadra: el resultado no es el esperado')
from mi_resultado
where (select count(*) from mi_resultado) <> 0;

select * from mi_resultado;
