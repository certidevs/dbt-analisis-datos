# Revisar cambios en equipo

Ficheros que la lección añade o cambia: `profiles.yml` con tres destinos
(`dev`, `referencia` y `revision`), `.gitignore`, `.sqlfluff`, el
`dbt_project.yml` con `info_schema`, el check de descripciones
(`checks/modelos_con_descripcion.sql`) y la plantilla del flujo de GitHub
Actions en `.github/workflows/dbt.yml`.

Copia los ficheros a tu proyecto y comprueba formato y descripciones:

```bash
uv run dbt lint models/marts/dim_productos.sql --rules CP01
uv run dbt check
uv run dbt build --target referencia
```
