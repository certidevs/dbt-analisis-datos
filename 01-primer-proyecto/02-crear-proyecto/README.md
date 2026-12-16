# Instalar dbt y crear el proyecto

Los mismos ficheros de la lección anterior (`cargar.sql`, `dbt_project.yml` y
`profiles.yml`): la lección los crea desde cero en una carpeta nueva, con la
instalación y la comprobación de la conexión.

```bash
uv init --bare
uv add dbt
uv run dbt --version
duckdb < cargar.sql
uv run dbt debug
uv run dbt build
```
