# Módulo 3. Modelos

Qué es un modelo, cómo se referencia a otros modelos y a las fuentes, y cómo
se organiza el proyecto en capas. Todo el código de este módulo está en
[`proyecto-brujula/`](../proyecto-brujula/): los modelos `stg_`, el intermedio
y los hechos y dimensiones.

| Lección | Qué escribe en el proyecto |
|---|---|
| Modelos en dbt | `models/staging/stg_clientes.sql`, `stg_pedidos.sql`, `stg_lineas_pedido.sql` y el primer `models/marts/fct_pedidos.sql` |
| Fuentes y primera limpieza | `models/staging/_sources.yml` y los modelos `stg_productos.sql` y `stg_opiniones.sql` |
| Modelos que dependen de otros | El `ref()` entre `fct_pedidos` y sus staging |
| Capas, hechos y dimensiones | `models/intermediate/int_lineas_con_pedido.sql` y los `fct_`, `dim_clientes`, `dim_productos`, `dim_fechas` |
| Vista, tabla o efímero | El `config(materialized=...)` del intermedio y de los marts |

## Prácticas

[`practicas/`](practicas/) trae dos consultas nuevas sobre los modelos. Su
solución está en `soluciones/` y se comprueba con `uv run python comprobar.py`
desde la raíz del repositorio.

## Chuleta

[`chuleta.md`](chuleta.md) recoge la sintaxis de un modelo: `config`, `ref`,
`source`, `description` y las pruebas.
