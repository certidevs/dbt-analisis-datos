# Módulo 4. Tests y documentación

Cómo se declara lo que se espera de los datos y cómo se documenta el proyecto.
Todo el código de este módulo está en [`proyecto-brujula/`](../proyecto-brujula/).

| Lección | Qué escribe en el proyecto |
|---|---|
| schema.yml en dbt | Las descripciones de `models/staging/pruebas.yml` y el bloque `docs` de `models/staging/_docs.md` |
| Pruebas genéricas de datos | Las pruebas de columnas de `models/staging/pruebas.yml` |
| Pruebas singulares y unitarias | `tests/ventas_cuadran_con_origen.sql` |
| Documentación y linaje | `models/marts/documentacion.yml` |
| Estrategias de pruebas en dbt | `models/marts/pruebas.yml`, `tests/assert_ventas_importe_positivo.sql`, `tests/assert_ventas_sin_fecha_futura.sql` y el contrato de `dim_canales` |

## Prácticas

[`practicas/`](practicas/) trae dos comprobaciones nuevas: una prueba singular
y un recuento por año. Su solución está en `soluciones/` y se comprueba con
`uv run python comprobar.py` desde la raíz del repositorio.
