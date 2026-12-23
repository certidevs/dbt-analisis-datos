# Chuleta de lo avanzado

Lo que se configura en un incremental, en un snapshot, en un hook y en una
exposición, con ejemplos en `proyecto-brujula/`.

| Qué | Cómo |
|---|---|
| Clave de un incremental | `{{ config(materialized='incremental', unique_key='pedido_id') }}` |
| Filtro que solo se aplica al repetir | `{% if is_incremental() %} and fecha >= (select max(fecha) from {{ this }}) {% endif %}` |
| Reconstruir el incremental entero | `dbt run --full-refresh --select fct_pedidos` |
| Guardar el historial de una tabla | `snapshots:` con `strategy: check` y `check_cols: [precio, coste]` |
| Columna que marca el cambio en el snapshot | `updated_at` en el `config` del snapshot |
| Registrar antes del modelo | `pre_hook="insert into ..."` en el `config` del modelo |
| Registrar al empezar la ejecución | `on-run-start:` en el `dbt_project.yml` |
| Registrar al acabar la ejecución | `on-run-end:` en el `dbt_project.yml` |
| Declarar un consumidor | `exposures:` con `type: dashboard` y `depends_on: [ref('fct_pedidos')]` |
| Ejecutar lo que depende de un consumidor | `dbt build --select +exposure:informe_ventas` |
| Escribir una materialización propia | `{% materialization parquet_export, adapter='duckdb' %}` |
| Comprobar la frescura de una fuente | `dbt source freshness` |

Las filas del snapshot están en `snapshots/precios.yml`, las de los hooks en el
`dbt_project.yml` y en `models/marts/ventas_por_canal.sql`, y la de la
exposición en `models/marts/documentacion.yml`.
