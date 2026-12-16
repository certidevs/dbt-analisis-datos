# Modelos que dependen de otros

Fichero que la lección cambia: `models/fct_pedidos.sql`, ahora construido con
`ref()` desde los modelos de limpieza en lugar de leer las tablas en crudo
directamente. Borra la versión anterior y copia esta en `models/`:

```bash
uv run dbt run --select +fct_pedidos
uv run dbt ls --select stg_pedidos+
```
