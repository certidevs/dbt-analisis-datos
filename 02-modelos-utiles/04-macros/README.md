# Reglas compartidas con macros

Ficheros que la lección añade o cambia: las macros (`macros/importes.sql` y
`macros/canales.sql`), `models/staging/stg_lineas_pedido.sql`, que llama a la
macro del importe, el resumen mensual por canal
(`models/marts/resumen_canales.sql`), los paquetes (`packages.yml`) y el
`dbt_project.yml` con la variable `fecha_inicio`. Además lleva `chuleta.md`,
con los bloques de Jinja y los seleccionadores en tabla.

Copia los ficheros a tu proyecto e instala los paquetes:

```bash
uv run dbt deps
uv run dbt compile --select resumen_canales
uv run dbt run --select resumen_canales
```
