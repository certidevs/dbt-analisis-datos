# Módulo 2. Modelos para los informes

Organizar el proyecto en capas, separar hechos y dimensiones, elegir cómo
guarda dbt cada modelo, cargar solo lo nuevo y compartir reglas con macros y
variables.

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Capas, hechos y dimensiones | [`01-capas`](01-capas/) | El intermedio, los dos hechos, las tres dimensiones y el `dbt_project.yml` con las capas |
| Vista, tabla o efímero | [`02-materializaciones`](02-materializaciones/) | `comparar.sql` y el intermedio efímero |
| Cargar solo lo nuevo | [`03-incremental`](03-incremental/) | `fct_pedidos.sql` incremental y las tres noches simuladas |
| Reglas compartidas con macros | [`04-macros`](04-macros/) | Las macros, el resumen por canal, `packages.yml`, la variable `fecha_inicio` y `chuleta.md` |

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
