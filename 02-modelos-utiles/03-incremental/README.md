# Cargar solo lo nuevo

Ficheros que la lección añade o cambia: `models/marts/fct_pedidos.sql`, ahora
incremental con clave única y ventana de siete días, y los tres guiones de
simulación de noches (`noche1.sql`, `noche2.sql` y `noche3.sql`) con su
comprobación (`comprobar.sql`).

Ejecuta las noches en orden sobre una copia de prácticas, porque cambian los
datos en crudo:

```bash
duckdb tienda.duckdb -c ".read noche1.sql"
uv run dbt run --select fct_pedidos --full-refresh
duckdb tienda.duckdb -c ".read comprobar.sql"
```
