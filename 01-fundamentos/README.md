# Módulo 1. Fundamentos

Qué es dbt, cómo encaja en un flujo ELT y en qué se diferencia dbt Core de dbt
Cloud. Las cuatro lecciones montan un proyecto mínimo desde cero; ese proyecto
ya está montado en [`proyecto-brujula/`](../proyecto-brujula/), así que aquí
no hay carpetas de lección.

| Lección | Qué lleva |
|---|---|
| Introducción a dbt | `cargar.sql`, `dbt_project.yml` y `profiles.yml`, que están en el proyecto |
| ELT vs ETL | La carga a las tablas en crudo y un primer modelo de ventas por canal |
| Analytics engineering | El trabajo en una rama con `dbt build --select` y sus pruebas |
| dbt Core vs dbt Cloud | Tabla comparativa: no escribe ficheros |

## Prácticas

[`practicas/`](practicas/) trae dos consultas nuevas sobre las tablas en
crudo. Su solución está en `soluciones/` y se comprueba con `uv run python
comprobar.py` desde la raíz del repositorio.

## Chuleta

No lleva: este módulo no tiene sintaxis que consultar.
