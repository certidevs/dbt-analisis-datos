"""Avisa de los modelos que tardan más que un límite.

Uso, desde la carpeta del proyecto dbt, después de un `dbt build`:

    uv run python scripts/check_model_performance.py 300

Sale con 1 si algum modelo supera el límite, para que el flujo pare.
"""

import json
import sys

limite = float(sys.argv[1]) if len(sys.argv) > 1 else 300  # segundos

with open("target/run_results.json") as f:
    results = json.load(f)

# Modelos que tardaron más que el límite
slow_models = [
    r for r in results["results"]
    if r["unique_id"].startswith("model.")
    and r["status"] == "success"
    and r["execution_time"] > limite
]

if slow_models:
    print("WARN: modelos lentos detectados:")
    for m in slow_models:
        print(f"  {m['unique_id']}: {m['execution_time']:.2f} s")
    sys.exit(1)

print(f"OK: ningún modelo supera {limite:g} s")
