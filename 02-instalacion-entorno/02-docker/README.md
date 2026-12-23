# dbt en Docker

Los ficheros de la lección de Docker, tal como los escribe:

| Fichero | Qué es |
|---|---|
| `Dockerfile` | La imagen con Python, Git y los adaptadores de DuckDB y PostgreSQL |
| `docker-compose.yml` | Los dos servicios: `dbt` y `postgres`, con su volumen y su variable de entorno |
| `profiles/profiles.example.yml` | El perfil de dentro del contenedor, con los dos destinos |

Este perfil es un fichero de ejemplo: cópialo a `profiles/profiles.yml` antes de
usarlo, porque el destino `pg` espera un PostgreSQL que levanta Compose.

La contraseña se guarda en un `.env` junto al `docker-compose.yml`, y ese
fichero va al `.gitignore`:

```bash
echo 'POSTGRES_PASSWORD=clave_local_dbt' > .env
```

Construyes la imagen y ejecutas dbt desde la carpeta del proyecto:

```bash
docker build -t dbt-aula .
docker compose run --rm dbt debug
docker compose run --rm dbt build
```

Estos ficheros no se ejecutan en el flujo de comprobación del repositorio:
necesitan Docker.
