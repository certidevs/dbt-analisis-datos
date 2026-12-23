# CI/CD con GitHub Actions para dbt

El flujo que valida cada pull request, tal como lo escribe la lección. Copia el
fichero a `.github/workflows/dbt-ci.yml` en tu proyecto:

```bash
mkdir -p .github/workflows
cp 08-produccion/03-cicd-github-actions/.github/workflows/dbt-ci.yml .github/workflows/
```

Usa el destino `ci` del `profiles.yml`, que construye en el esquema `ci`, y
guarda `target/` como artefacto durante siete días. El flujo no se ejecuta aquí:
el de este repositorio, que comprueba el código, está en
[`.github/workflows/comprobar.yml`](../../.github/workflows/comprobar.yml).
