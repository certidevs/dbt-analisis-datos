# Capas, hechos y dimensiones

Ficheros que la lección añade: el modelo intermedio
(`models/intermediate/int_lineas_con_pedido.sql`), los dos hechos y las tres
dimensiones (`models/marts/`) y el `dbt_project.yml` actualizado, con la
materialización de cada capa.

Mueve `models/fuentes.yml` y los cinco `stg_` a `models/staging/` (los
ficheros no cambian), borra el `models/fct_pedidos.sql` viejo y copia estos
ficheros a tu proyecto:

```bash
uv run dbt run
```
