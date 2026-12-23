FROM python:3.12-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir dbt-duckdb dbt-postgres
WORKDIR /workspace
ENV DBT_PROFILES_DIR=/workspace/profiles
ENTRYPOINT ["dbt"]
