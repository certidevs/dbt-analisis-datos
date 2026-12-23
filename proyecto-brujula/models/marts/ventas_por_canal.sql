{{ config(
    materialized='table',
    pre_hook=(
        "insert into " ~ target.schema ~ ".hook_log "
        ~ "values (current_timestamp, 'pre-modelo', "
        ~ "'{{ this.identifier }}')"
    ),
    post_hook=(
        "insert into " ~ target.schema ~ ".hook_log "
        ~ "values (current_timestamp, 'post-modelo', "
        ~ "'{{ this.identifier }}')"
    )
) }}

select
    canal,
    count(distinct pedido_id) as pedidos,
    round(sum(importe_linea), 2) as ventas
from {{ ref('int_ventas') }}
group by canal
