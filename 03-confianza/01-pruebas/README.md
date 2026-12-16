# Pruebas de datos y de lógica

Ficheros que la lección añade: las pruebas de los modelos de staging
(`models/staging/pruebas.yml`, con la prueba unitaria de la fórmula del
importe) y la prueba SQL de que las ventas cuadran con el origen
(`tests/ventas_cuadran_con_origen.sql`).

Copia los ficheros a tu proyecto y construye con pruebas:

```bash
uv run dbt build
uv run dbt test --select test_type:unit
```
