# Chuleta de Jinja en dbt

La sintaxis de las macros y de las plantillas, con ejemplos que están en
`proyecto-brujula/`.

| Qué | Cómo |
|---|---|
| Comentario que no se ve en el SQL | `{# esto no se compila #}` |
| Variable del proyecto | `{{ var('fecha_inicio') }}` |
| Variable con valor por defecto | `{{ var('fecha_desde', '2024-01-01') }}` |
| Valor guardado en una variable | `{% set canales = ['App', 'Web'] %}` |
| Recorrer una lista | `{% for canal in canales %}...{% endfor %}` |
| Saber si vas al final del bucle | `{{ ',' if not loop.last }}` |
| Condición | `{% if target.name == 'ci' %}...{% elif target.name == 'dev' %}...{% endif %}` |
| Esquema y catálogo del destino | `{{ target.schema }}` y `{{ target.name }}` |
| Saber si es una carga incremental | `{% if is_incremental() %}...{% endif %}` |
| La relación que se está construyendo | `{{ this }}` |
| Macro propia | `{{ importe('unidades', 'precio', 'descuento') }}` |
| Macro de un paquete | `{{ dbt_utils.generate_surrogate_key(['pedido_id', 'fecha']) }}` |
| Elegir la macro del adaptador | `adapter.dispatch('importe_seguro', 'tienda')` |
| Devolver un valor desde una macro | `{{ return('1900-01-01') }}` |
| Ejecutar una consulta y quedarse el resultado | `{% set r = run_query(sql) %}` |
| Escribir por pantalla al construir | `{{ log('hecho', info=true) }}` |

Las filas de `var`, `set` y `for` están en `models/importe_por_canal.sql`; las
de macro propia y de paquete, en `models/marts/resumen_canales.sql` y
`models/ventas_con_clave.sql`.
