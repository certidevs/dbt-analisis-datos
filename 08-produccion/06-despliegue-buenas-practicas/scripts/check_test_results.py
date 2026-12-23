"""Falla si el último build dejó alguna prueba en rojo.

Uso, desde la carpeta del proyecto dbt, después de un `dbt build`:

    uv run python scripts/check_test_results.py

Sale con 1 si hay pruebas fallidas o con error.
"""

import json
import sys

with open("target/run_results.json") as f:
    results = json.load(f)

failed_tests = [
    r for r in results["results"]
    if r["status"] in ("fail", "error")
    and r["unique_id"].startswith("test.")
]

if failed_tests:
    print(f"ERROR: pruebas fallidas en producción: {len(failed_tests)}")
    for t in failed_tests:
        print(f"  FAILED: {t['unique_id']}")
    sys.exit(1)

print("OK: todas las pruebas han pasado")
