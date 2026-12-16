"""Comprueba las soluciones de las prácticas del módulo 1.

Uso, desde la carpeta del repositorio, con la base del proyecto cargada:

    uv run python 01-primer-proyecto/practicas/comprobar.py

Abre la base del proyecto (proyecto-brujula/tienda.duckdb), ejecuta cada
solución de soluciones/ y compara el resultado con lo esperado.
"""

import sys
from datetime import date
from pathlib import Path

import duckdb

AQUI = Path(__file__).resolve().parent
RAIZ = AQUI.parents[1]
BASE = RAIZ / "proyecto-brujula" / "tienda.duckdb"

ESPERADO = {
    "practica_1_resuelta.sql": [
        ("App", 7899.84),
        ("Tienda", 4642.78),
        ("Web", 24349.5),
    ],
    "practica_2_resuelta.sql": [
        ("Madrid", 282),
        ("Barcelona", 259),
        ("Valencia", 120),
        ("Sevilla", 111),
        ("Bilbao", 98),
        ("Zaragoza", 88),
        ("A Coruña", 64),
        ("Málaga", 62),
        ("Granada", 58),
        ("Oviedo", 58),
    ],
}


def normalizar(filas):
    """Convierte cada fila en una tupla comparable: decimales redondeados y
    fechas como texto."""
    salida = []
    for fila in filas:
        celdas = []
        for celda in fila:
            if type(celda).__name__ == "Decimal":
                celda = float(celda)
            if isinstance(celda, date):
                celda = celda.isoformat()
            if isinstance(celda, float):
                celda = round(celda, 2)
            celdas.append(celda)
        salida.append(tuple(celdas))
    return salida


def iguales(obtenido, esperado):
    """Compara fila a fila; los importes toleran un céntimo, porque la suma de
    decimales puede variar ese poco según el orden."""
    if len(obtenido) != len(esperado):
        return False
    for fila_o, fila_e in zip(obtenido, esperado):
        for celda_o, celda_e in zip(fila_o, fila_e):
            if isinstance(celda_o, float) and isinstance(celda_e, float):
                if abs(celda_o - celda_e) > 0.011:
                    return False
            elif celda_o != celda_e:
                return False
    return True


def main():
    if not BASE.exists():
        sys.exit(
            "Falta la base del proyecto. Ejecuta antes "
            "uv run python proyecto-brujula/cargar.py"
        )
    con = duckdb.connect(str(BASE), read_only=True)
    fallos = 0
    for fichero, esperado in sorted(ESPERADO.items()):
        sql = (AQUI / "soluciones" / fichero).read_text(encoding="utf-8")
        obtenido = normalizar(con.execute(sql).fetchall())
        if iguales(obtenido, esperado):
            print(f"  OK {fichero}")
        else:
            fallos += 1
            print(f"  FAIL {fichero}")
            print(f"    esperado: {esperado}")
            print(f"    obtenido: {obtenido}")
    con.close()
    if fallos:
        sys.exit(f"{fallos} soluciones no cuadran")
    print("Todas las soluciones cuadran")


if __name__ == "__main__":
    main()