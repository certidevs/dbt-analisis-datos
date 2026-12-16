"""Crea la base tienda.duckdb con las tablas en crudo a partir de los CSV.

Uso, desde la carpeta del repositorio:

    uv run python proyecto-brujula/cargar.py

Hace lo mismo que `duckdb < cargar.sql` ejecutado desde proyecto-brujula/,
pero con el controlador de DuckDB de Python, que ya trae el entorno. Como la
carga se ejecuta una vez sobre una base nueva, borra la base anterior si
existe.
"""

from pathlib import Path

import duckdb

AQUI = Path(__file__).resolve().parent
DATOS = AQUI.parents[0] / "datos"  # la carpeta datos del repositorio
BASE = AQUI / "tienda.duckdb"

TABLAS = ["pedidos", "lineas_pedido", "productos", "clientes", "opiniones"]


def cargar() -> None:
    if BASE.exists():
        BASE.unlink()
    con = duckdb.connect()
    con.execute(f"ATTACH '{BASE}' AS t (STORAGE_VERSION 'v1.4.0')")
    con.execute("CREATE SCHEMA t.crudo")
    for tabla in TABLAS:
        con.execute(f"CREATE TABLE t.crudo.{tabla} AS FROM '{DATOS / (tabla + '.csv')}'")
        print(f"  crudo.{tabla}")
    con.close()
    print(f"Base creada en {BASE}")


if __name__ == "__main__":
    cargar()