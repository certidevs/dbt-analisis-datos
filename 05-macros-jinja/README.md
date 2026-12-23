# Módulo 5. Macros y Jinja

Cómo escribir una sola vez la regla que se repite. El código de este módulo
está en [`proyecto-brujula/`](../proyecto-brujula/): las macros, los modelos
que las usan y los paquetes.

| Lección | Qué escribe en el proyecto |
|---|---|
| Jinja en dbt: variables, condiciones y bucles | `models/staging/stg_ventas.sql`, `models/ventas_desde_fecha.sql`, `models/importe_por_canal.sql`, `models/ventas_en_entorno.sql` y las `vars` del `dbt_project.yml` |
| Reglas compartidas con macros | `macros/importes.sql`, `macros/canales.sql`, `models/marts/resumen_canales.sql` y el `packages.yml` |
| Paquetes en dbt | `models/ventas_con_clave.sql` y su YAML, `models/utils/dim_dates.sql`, `models/marts/importe_por_categoria_y_canal.sql` y `models/marts/ventas_por_semana.sql` |
| Macros avanzadas en dbt | `macros/generate_schema_name.sql`, `macros/importe_seguro.sql` y `models/marts/importe_convertido.sql` |

## Prácticas

[`practicas/`](practicas/) trae dos consultas sobre los modelos que escriben
las macros. Su solución está en `soluciones/` y se comprueba con `uv run
python comprobar.py` desde la raíz del repositorio.

## Chuleta

[`chuleta.md`](chuleta.md) recoge la sintaxis de Jinja dentro de dbt: `config`,
`var`, `ref`, `source`, `adapter.dispatch` y las macros.
