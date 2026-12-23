# Módulo 2. Instalación y entorno

Instalar dbt, dejarlo hablar con el almacén y crear el primer proyecto. El
proyecto que descargas con el curso ya trae `dbt_project.yml`, `profiles.yml`
y `cargar.sql`; las dos lecciones que necesitan un entorno aparte llevan su
carpeta.

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Instalar dbt y crear el proyecto | | `cargar.sql`, `dbt_project.yml` y `profiles.yml` |
| dbt en Docker | [`02-docker`](02-docker/) | El `Dockerfile`, el `docker-compose.yml` y el perfil de dentro del contenedor |
| profiles.yml y conexión al warehouse | [`03-profiles-conexion`](03-profiles-conexion/) | Un `profiles.example.yml` con los warehouses de pago |
| Primer proyecto con dbt | | La estructura que crea `dbt init` y el ciclo `dbt run`, `dbt test` y `dbt build` |

## Prácticas

[`practicas/`](practicas/) trae dos consultas para mirar la base que has
cargado. Su solución está en `soluciones/` y se comprueba con `uv run python
comprobar.py` desde la raíz del repositorio.
