# Módulo 7. Avanzado

Modelos incrementales, historial de cambios, hooks, materializaciones propias y
consumidores declarados. Casi todo el código está en
[`proyecto-brujula/`](../proyecto-brujula/); las noches simuladas de la lección
incremental llevan carpeta.

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Cargar solo lo nuevo | [`01-modelos-incrementales`](01-modelos-incrementales/) | Las tres noches simuladas y su comprobación; el modelo es `models/marts/fct_pedidos.sql` |
| Historial de cambios con snapshots | | `snapshots/precios.yml` |
| Hooks en dbt | | Los hooks del `dbt_project.yml`, los de `models/marts/ventas_por_canal.sql` y `macros/log_model_execution.sql` |
| Materializaciones personalizadas en dbt | | `macros/materializations/materialization_parquet_export.sql` |
| Exposures en dbt | | La exposición `informe_ventas` en `models/marts/documentacion.yml` |

## Prácticas

[`practicas/`](practicas/) trae dos consultas sobre el modelo incremental. Su
solución está en `soluciones/` y se comprueba con `uv run python comprobar.py`
desde la raíz del repositorio.

## Chuleta

[`chuleta.md`](chuleta.md) recoge lo que se configura en un incremental, en un
snapshot, en un hook y en una exposición.
