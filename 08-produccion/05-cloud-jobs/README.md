# Jobs programados con dbt Core

El flujo programado de la lección y el script que lee los resultados de la
última ejecución. Copia los dos ficheros a tu proyecto:

```bash
mkdir -p .github/workflows
cp 08-produccion/05-cloud-jobs/.github/workflows/dbt-job.yml .github/workflows/
cp 08-produccion/05-cloud-jobs/resultados.py .
```

El `cron` usa la zona horaria de Madrid, así que el job corre a las 6:15. El
`dbt docs generate --no-compile` es el que conserva los resultados del build en
`target/run_results.json`; sin `--no-compile` el fichero se queda vacío y
`resultados.py` no cuenta nada:

```bash
uv run dbt docs generate --no-compile --quiet --target dev
uv run python resultados.py
```

Los dos ficheros no se ejecutan en el flujo de comprobación del repositorio: el
`cron` solo lo dispara GitHub.
