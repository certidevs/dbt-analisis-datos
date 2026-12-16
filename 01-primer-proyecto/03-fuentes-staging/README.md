# Fuentes y primera limpieza

Ficheros que la lección añade: la declaración de las fuentes
(`models/fuentes.yml`) y los cinco modelos de limpieza (`models/stg_*.sql`),
uno por tabla en crudo.

Copia los ficheros a `models/` de tu proyecto y construye:

```bash
uv run dbt show --select stg_pedidos --limit 3
uv run dbt run
uv run dbt compile --select stg_pedidos
```
