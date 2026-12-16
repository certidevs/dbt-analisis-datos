# Módulo 1. De consultas sueltas a modelos

Las primeras piezas del proyecto: la definición de venta en un solo sitio, la
instalación de dbt con uv, las fuentes y los modelos de limpieza, y los
modelos que dependen unos de otros con `ref()`.

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Una sola definición de venta | [`01-una-definicion`](01-una-definicion/) | `cargar.sql`, los dos YAML y el primer modelo con sus pruebas |
| Instalar dbt y crear el proyecto | [`02-crear-proyecto`](02-crear-proyecto/) | `cargar.sql`, `dbt_project.yml` y `profiles.yml` |
| Fuentes y primera limpieza | [`03-fuentes-staging`](03-fuentes-staging/) | `fuentes.yml` y los cinco modelos `stg_` |
| Modelos que dependen de otros | [`04-ref-dependencias`](04-ref-dependencias/) | `fct_pedidos.sql` con `ref()` |

Cada carpeta lleva solo los ficheros que esa lección añade o cambia, con su
`README` que dice cómo aplicarlos. El proyecto completo, ya construido, está
en [`../proyecto-brujula/`](../proyecto-brujula/).

Además de las lecciones hay una carpeta
[`practicas/`](practicas/) con dos prácticas nuevas y sus soluciones en
`practicas/soluciones/`.

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
uv run python proyecto-brujula/cargar.py
cd proyecto-brujula && uv run dbt deps && uv run dbt build
```

La explicación de cada paso está en la lección del curso.
