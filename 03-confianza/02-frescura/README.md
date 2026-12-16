# Frescura e historial de cambios

Ficheros que la lección añade o cambia: `models/staging/fuentes.yml`, con la
comprobación de frescura de los pedidos, y el snapshot de precios y costes
(`snapshots/precios.yml`).

Copia los ficheros a tu proyecto y ejecuta:

```bash
uv run dbt freshness
uv run dbt snapshot
```

Con los datos de prácticas la frescura falla a propósito: los pedidos
terminan el 31 de diciembre de 2025.
