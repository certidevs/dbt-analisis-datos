# resultados.py
import json

with open("target/run_results.json") as fichero:
    datos = json.load(fichero)

orden = datos["args"]["which"]
print(f"{orden}: {len(datos['results'])} resultados")
