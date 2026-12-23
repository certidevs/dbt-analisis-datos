# Proyecto Brújula: el proyecto dbt del curso

El proyecto dbt completo, tal como lo dejan las lecciones. Partimos del proyecto
que descargas con el curso y le añadimos, en su sitio, lo que escribe cada
lección: las tres capas, la macro del importe, el modelo incremental, las
pruebas, el snapshot, la documentación y los destinos de revisión.

## Cómo ejecutarlo

Desde la carpeta del repositorio:

```bash
# Crea el entorno e instala dbt y DuckDB
uv sync

# Descarga y descomprime los datos de Brújula en datos/
uv run python datos/descargar.py

# Crea la base proyecto-brujula/tienda.duckdb con las tablas en crudo
cd proyecto-brujula
uv run duckdb -no-init -f cargar.sql

# Descarga los paquetes y construye modelos, pruebas, snapshot y check
uv run dbt deps
uv run dbt build
```

`dbt build` construye los modelos, ejecuta las pruebas de datos, la prueba
singular de los importes, el snapshot de precios y el check de descripciones, y
termina sin errores y sin avisos.

Para mirar la base:

```bash
uv run duckdb proyecto-brujula/tienda.duckdb -ui
```

Y la documentación, con el sitio servido en local:

```bash
uv run dbt docs generate
uv run dbt docs serve --no-open
```

## Qué fichero sale de qué lección

| Fichero | Lección que lo escribe |
|---|---|
| `dbt_project.yml` | Instalar dbt y crear el proyecto; Jinja en dbt (las `vars`); Seeds en dbt; Hooks en dbt |
| `profiles.yml` | profiles.yml y conexión al warehouse; Gestión de entornos; Revisar cambios en equipo (el destino `revision`) |
| `cargar.sql` | Introducción a dbt (con las rutas de los CSV adaptadas) |
| `packages.yml` y `package-lock.yml` | Reglas compartidas con macros y Paquetes en dbt |
| `.sqlfluff` | Revisar cambios en equipo |
| `models/staging/_sources.yml` | Fuentes y primera limpieza; Pruebas de sources; Frescura de las fuentes |
| `models/staging/pruebas.yml` | schema.yml en dbt; Pruebas genéricas de datos |
| `models/staging/_docs.md` | schema.yml en dbt |
| `models/staging/stg_pedidos.sql` | Fuentes y primera limpieza |
| `models/staging/stg_lineas_pedido.sql` | Reglas compartidas con macros |
| `models/staging/stg_clientes.sql`, `stg_productos.sql`, `stg_opiniones.sql` | Fuentes y primera limpieza |
| `models/staging/stg_ventas.sql` | Jinja en dbt |
| `models/intermediate/int_ventas.sql` | El proyecto de partida del curso |
| `models/intermediate/int_lineas_con_pedido.sql` | Capas, hechos y dimensiones |
| `models/marts/fct_pedidos.sql` | Cargar solo lo nuevo (el incremental) |
| `models/marts/fct_lineas.sql`, `dim_clientes.sql`, `dim_productos.sql`, `dim_fechas.sql` | Capas, hechos y dimensiones |
| `models/marts/ventas_por_canal.sql` | Hooks en dbt |
| `models/marts/resumen_canales.sql` | Reglas compartidas con macros |
| `models/marts/pruebas.yml` | Estrategias de pruebas en dbt |
| `models/marts/documentacion.yml` | Documentación y linaje; Exposures en dbt |
| `models/marts/` resto de modelos | El proyecto de partida del curso |
| `models/ventas_desde_fecha.sql`, `importe_por_canal.sql`, `ventas_en_entorno.sql` | Jinja en dbt |
| `models/ventas_con_clave.sql` y su YAML | Paquetes en dbt |
| `models/utils/dim_dates.sql` | Paquetes en dbt |
| `models/ventas_con_tipo_canal.sql` | Seeds en dbt |
| `macros/importes.sql`, `macros/canales.sql` | Reglas compartidas con macros |
| `macros/generate_schema_name.sql` | Macros avanzadas en dbt; Gestión de entornos |
| `macros/importe_seguro.sql` | Macros avanzadas en dbt |
| `macros/log_model_execution.sql` | Hooks en dbt |
| `macros/materializations/materialization_parquet_export.sql` | Materializaciones personalizadas |
| `seeds/mapa_canales.csv` y `seeds/_seeds.yml` | Seeds en dbt |
| `snapshots/precios.yml` | Historial de cambios con snapshots |
| `tests/ventas_cuadran_con_origen.sql` | Pruebas singulares y unitarias |
| `tests/assert_*.sql` | Estrategias de pruebas en dbt |
| `checks/modelos_con_descripcion.sql` | Revisar cambios en equipo |

## Cuatro detalles de este repositorio

- **Dónde se ejecuta cada orden.** Las órdenes de dbt van desde esta carpeta,
  donde está el `profiles.yml`. Solo `datos/descargar.py` y `comprobar.py` van
  desde la raíz del repositorio.
- **La carga se ejecuta una vez sobre una base nueva.** Borra las tablas de
  `crudo` si ya existen; si abres la base con el cliente de DuckDB, ciérrala
  antes, porque los dos programas no la comparten a la vez.
- **La frescura falla con estos datos, a propósito.** Los pedidos terminan el
  31 de diciembre de 2025 y la comprobación espera datos de hace menos de dos
  días. `dbt build` no la ejecuta; `dbt source freshness` sí, y ese fallo es el
  que enseña la lección.
- **El materializado propio no se aplica a ningún modelo.** El proyecto deja
  `ventas_por_canal` como tabla; la lección lo cambia a `parquet_export` para
  enseñar la macro y vuelve atrás.

La explicación de cada pieza está en las lecciones del curso.
