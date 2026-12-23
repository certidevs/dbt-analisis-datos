# Módulo 6. Seeds y sources

Los datos que trae el proyecto y lo que dbt comprueba de ellos antes de
transformar. El código de este módulo está en el proyecto dbt,
[`proyecto-brujula/`](../proyecto-brujula/).

| Lección | Qué escribe en el proyecto |
|---|---|
| Seeds en dbt | `seeds/mapa_canales.csv`, `seeds/_seeds.yml`, la configuración `seeds` del `dbt_project.yml` y `models/ventas_con_tipo_canal.sql` |
| Frescura de las fuentes | El `loaded_at_field` y el `freshness` de `crudo.pedidos` en `models/staging/_sources.yml` |
| Pruebas de sources en dbt | Las pruebas por columna y por tabla del `models/staging/_sources.yml` |

## Prácticas

[`practicas/`](practicas/) trae dos consultas: una sobre el cruce del seed con
la fuente y otra sobre el snapshot de precios. Su solución está en
`soluciones/` y se comprueba con `uv run python comprobar.py` desde la raíz
del repositorio.
