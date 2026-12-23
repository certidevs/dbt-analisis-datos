# Buenas prácticas de despliegue

Las piezas reutilizables de la lección. Se copian a tu proyecto; el proyecto de
prueba de la lección (`mi_proyecto`, con sus modelos `stg_orders` y
`fct_orders`) no es el del repositorio, así que aquí solo están las piezas
generales.

| Fichero | Qué hace |
|---|---|
| `scripts/check_model_performance.py` | Falla si algún modelo tarda más que el límite que le pases |
| `scripts/check_test_results.py` | Falla si el último build dejó alguna prueba en rojo |
| `macros/publicar.sql` | Crea las vistas de `analytics` sobre el esquema del color que publiques |

Los dos scripts leen `target/run_results.json`, así que se ejecutan después de
un `dbt build` desde la carpeta del proyecto:

```bash
uv run python scripts/check_model_performance.py 300
uv run python scripts/check_test_results.py
```

La macro `publicar` se llama desde un `dbt run-operation` y crea las vistas del
esquema `analytics`:

```bash
uv run dbt run-operation publicar --args "{color: azul}"
```

Ninguno de los tres se ejecuta en el flujo de comprobación del repositorio:
esperan un proyecto tuyo con sus propios modelos.
