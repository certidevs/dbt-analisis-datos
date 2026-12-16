# Una sola definición de venta

Ficheros que la lección añade al proyecto `tienda`: la carga de los datos
(`cargar.sql`), los dos YAML del proyecto, el primer modelo
(`models/fct_pedidos.sql`, construido directamente de las tablas en crudo) y
sus pruebas (`models/schema.yml`).

Copia estos ficheros a la carpeta de tu proyecto, la que tiene `datos/` al
lado, y sigue la lección:

```bash
duckdb < cargar.sql
uv run dbt build
```
