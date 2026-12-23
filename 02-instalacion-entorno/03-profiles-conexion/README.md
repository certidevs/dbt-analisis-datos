# profiles.yml y conexión al warehouse

Un `profiles.example.yml` con los destinos que enseña la lección: PostgreSQL en
local, Snowflake y BigQuery. Es un fichero de ejemplo, no se prueba: los tres
destinos necesitan una cuenta y unas credenciales que no van al repositorio.

Cópialo y quédate con lo que uses:

```bash
cp 02-instalacion-entorno/03-profiles-conexion/profiles.example.yml profiles/profiles.yml
```

Cambia `account`, `project`, `keyfile` y los esquemas por los tuyos, y exporta
las variables que lee el fichero: `DBT_PG_PASSWORD`, `SNOWFLAKE_PASSWORD` y
la ruta de la clave de servicio. Después, `dbt debug` comprueba la conexión.
