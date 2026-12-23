# Módulo 8. Producción

Entornos, revisión en equipo, integración continua y despliegue. El proyecto
lleva los destinos, el check de descripciones y el `.sqlfluff`; los flujos y
los scripts de las lecciones llevan carpeta.

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Revisar cambios en equipo | | El destino `revision` del `profiles.yml`, el `.sqlfluff` y `checks/modelos_con_descripcion.sql` |
| Gestión de entornos en dbt Core | | Los destinos `dev`, `ci` y `prod` del `profiles.yml` y `macros/generate_schema_name.sql` |
| CI/CD con GitHub Actions para dbt | [`03-cicd-github-actions`](03-cicd-github-actions/) | El flujo que valida cada pull request |
| Slim CI en dbt | | Las órdenes `--select state:modified+`; la lección cambia un modelo en una rama |
| Jobs programados con dbt Core | [`05-cloud-jobs`](05-cloud-jobs/) | El flujo programado y el script que lee los resultados |
| Buenas prácticas de despliegue de dbt | [`06-despliegue-buenas-practicas`](06-despliegue-buenas-practicas/) | Los dos scripts de comprobación y la macro de publicar |

## Prácticas

[`practicas/`](practicas/) trae dos revisiones de los modelos antes de
publicarlos. Su solución está en `soluciones/` y se comprueba con `uv run
python comprobar.py` desde la raíz del repositorio.
