# Proyecto Brújula: el proyecto terminado de dbt

El proyecto dbt completo, en el estado en que lo dejan las tres últimas
lecciones del curso: las tres capas (`staging`, `intermediate`, `marts`), la
macro del importe, el modelo incremental de pedidos, las pruebas de datos y
unitarias, el snapshot de precios, la documentación y los destinos de
revisión.

En cada carpeta de lección hay solo los ficheros que esa lección añade o
cambia; aquí están todos juntos, ya construidos.

## Cómo ejecutarlo

Desde la carpeta del repositorio:

```bash
# Crea el entorno e instala dbt y DuckDB
uv sync

# Descarga y descomprime los datos de Brújula en datos/
uv run python datos/descargar.py

# Crea la base proyecto-brujula/tienda.duckdb con las tablas en crudo
uv run python proyecto-brujula/cargar.py

# Descarga los paquetes de dbt (dbt_utils) y construye modelos y pruebas
cd proyecto-brujula
uv run dbt deps
uv run dbt build
```

`dbt build` construye los 12 modelos, ejecuta las pruebas de datos, la prueba
unitaria de la fórmula del importe, el snapshot de precios y el check de
descripciones. Termina con un `no-op`: el modelo efímero
`int_lineas_con_pedido` no se construye, porque no existe en la base.

Para mirar la base:

```bash
duckdb tienda.duckdb -ui
```

Y la documentación, con el sitio servido en local:

```bash
uv run dbt docs generate
uv run dbt docs serve --no-open
```

## Qué lleva

| Pieza | Qué es |
|---|---|
| `cargar.sql` y `cargar.py` | Crean las tablas de `crudo` a partir de los CSV |
| `dbt_project.yml` | Nombre del proyecto, capas, variables y metadatos |
| `profiles.yml` | Los tres destinos: `dev`, `referencia` y `revision` |
| `packages.yml` | El paquete `dbt_utils` |
| `models/staging/` | Fuentes, limpieza por tabla, pruebas y prueba unitaria |
| `models/intermediate/` | La unión de líneas y pedidos, efímera |
| `models/marts/` | Hechos, dimensiones, resumen por canal y documentación |
| `macros/` | La fórmula del importe y la columna por canal |
| `snapshots/` | El historial de precios y costes de los productos |
| `tests/` | La prueba de que las ventas cuadran con el origen |
| `checks/` | La comprobación de descripciones de los modelos finales |
| `.sqlfluff` | El motor de plantillas para `dbt lint` |

## Dos detalles de este repositorio

- **Las rutas de los datos.** En el curso los CSV están en `datos/`, al lado
  del proyecto. Aquí están dos niveles arriba, así que `cargar.sql` los busca
  en `../datos/` y `cargar.py` calcula la ruta desde su propio fichero.
- **La carga se ejecuta una vez sobre una base nueva.** `cargar.py` borra la
  base anterior si existe; si usas `cargar.sql` con el cliente de DuckDB,
  borra antes el fichero `tienda.duckdb`.

La explicación de cada pieza está en las lecciones del curso.