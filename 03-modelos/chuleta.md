# Chuleta de modelos

La sintaxis que pesa del módulo 3, con un ejemplo que funciona en
`proyecto-brujula/`.

| Qué | Cómo |
|---|---|
| Materializar como tabla | `{{ config(materialized='table') }}` |
| Materializar como vista | `{{ config(materialized='view') }}` |
| No crear relación | `{{ config(materialized='ephemeral') }}` |
| Cargar solo lo nuevo | `{{ config(materialized='incremental', unique_key='pedido_id') }}` |
| Referir otro modelo | `from {{ ref('stg_pedidos') }}` |
| Leer una fuente | `from {{ source('brujula', 'pedidos') }}` |
| Cambiar de esquema | `{{ config(schema='reporting') }}` |
| Poner una etiqueta | `{{ config(tags=['diario']) }}` |
| Guardar los fallos de una prueba | `unique:` con `config: store_failures: true` |
| Describir el modelo | `description: "..."` bajo el nombre en el YAML |
| Probar una columna | `data_tests: [unique, not_null]` |
| Probar los valores de una columna | `accepted_values` con `arguments: values: ['a', 'b']` |
| Probar que la clave existe en otra tabla | `relationships` con `arguments: to: ref('stg_clientes') field: cliente_id` |
| Ejecutar solo un modelo y sus dependencias | `dbt run --select +fct_pedidos` |

Las cuatro primeras filas se leen en los `config` de `models/marts/` y de
`models/intermediate/`; las pruebas, en `models/staging/pruebas.yml`. Las
selecciones parciales con `dbt build` necesitan el proyecto construido una vez
entera, porque las pruebas de staging miran las tablas de las que dependen.
