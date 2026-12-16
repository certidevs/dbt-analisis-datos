# Chuleta: Jinja, macros y seleccionadores

Lo visto en la lección de macros y en el resto del curso, con el proyecto
`tienda`. La explicación paso a paso está en la lección del curso.

## Bloques de Jinja

| Bloque | Qué hace |
|---|---|
| `{{ ... }}` | Escribe un valor en el SQL: `{{ ref('modelo') }}`, `{{ source('tienda', 'pedidos') }}`, `{{ var("fecha_inicio") }}` |
| `{% macro nombre(param) %} ... {% endmacro %}` | Una función de Jinja con nombre; los guiones `-%}` y `{%-` quitan los saltos de línea |
| `{% if is_incremental() %} ... {% endif %}` | Solo en las cargas posteriores a la primera |
| `{% set lista = dbt_utils.get_column_values(...) %}` | Guarda un valor para recorrerlo |
| `{% for x in lista %} ... {% endfor %}` | Genera columnas repetidas, una por valor |

## Config y materializaciones

| Pieza | Dónde | Qué hace |
|---|---|---|
| `{{ config(materialized='ephemeral') }}` | Principio del fichero | Pisa la materialización de la carpeta |
| `{{ config(materialized='incremental', unique_key='pedido_id') }}` | Principio del fichero | Añade solo las filas nuevas; sustituye las que coinciden |
| `{{ this }}` | Consulta | La propia relación del modelo |
| `+materialized: view` | `dbt_project.yml`, bajo la carpeta | Materialización por defecto de esa capa |
| `severity: warn`, `warn_if`, `error_if` | Pruebas en YAML | Avisa sin detener la construcción |

## Variables y paquetes

| Pieza | Dónde | Qué hace |
|---|---|---|
| `vars:` con `fecha_inicio: '2025-01-01'` | `dbt_project.yml` | Valor que los modelos leen con `var()` |
| `--vars "{fecha_inicio: 2025-07-01}"` | Orden `dbt run` | Sustituye la variable sin editar ficheros |
| `packages.yml` con `dbt-labs/dbt_utils` | Raíz del proyecto | Macros ya escritas de dbt Labs |
| `uv run dbt deps` | Orden | Descarga los paquetes declarados |

## Seleccionadores y destinos

| Orden o selector | Qué selecciona |
|---|---|
| `--select +fct_pedidos` | El modelo y todo lo anterior del que depende |
| `--select stg_pedidos+` | El modelo y todo lo posterior que depende de él |
| `--select test_type:unit` | Solo las pruebas unitarias |
| `--select 'state:modified+'` | Lo modificado y sus dependientes, comparado con un manifiesto |
| `--defer --state estado` | Resuelve lo no seleccionado desde el manifiesto de referencia |
| `--target referencia` / `--target revision` | Otro destino del `profiles.yml`, otro esquema |
| `--full-refresh` | Reconstruye el incremental desde cero |

## Leer el mensaje de error

| Error | Significado |
|---|---|
| `UnusedConfigKey` con `modell-paths` | La clave del YAML está mal escrita |
| `DependencyNotFound` con `tienda.pedidoss` | El nombre de `source()` no coincide con el YAML |
| `CyclicDependency` | Dos modelos se necesitan el uno al otro; no hay orden posible |
| `StaleSource (dbt1063)` en `dbt freshness` | La fuente no tiene datos recientes; con los datos de prácticas es esperado |