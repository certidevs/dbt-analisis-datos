# Módulo 3. Datos en los que se confía

Pruebas de datos y unitarias, frescura de las fuentes, historial de precios
con snapshots, documentación con linaje y revisión de cambios en equipo.

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Pruebas de datos y de lógica | [`01-pruebas`](01-pruebas/) | `pruebas.yml` con la prueba unitaria y `ventas_cuadran_con_origen.sql` |
| Frescura e historial de cambios | [`02-frescura`](02-frescura/) | `fuentes.yml` con frescura y el snapshot `precios.yml` |
| Documentación y linaje | [`03-documentacion`](03-documentacion/) | `documentacion.yml` con descripciones y exposición |
| Revisar cambios en equipo | [`04-revision`](04-revision/) | `profiles.yml` con tres destinos, `.sqlfluff`, el check y el flujo de Actions |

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
