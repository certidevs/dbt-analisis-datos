# Vista, tabla o efímero

Ficheros que la lección añade o cambia: `comparar.sql`, que compara el precio
de la vista y de la tabla después de cambiar el origen, y
`models/intermediate/int_lineas_con_pedido.sql`, ahora efímero con `config()`.

Copia los ficheros a tu proyecto y mira la comparación:

```bash
duckdb tienda.duckdb -c "update crudo.productos set precio = 139.90 where producto_id = 101"
duckdb tienda.duckdb -c ".read comparar.sql"
uv run dbt run --select dim_productos
```
