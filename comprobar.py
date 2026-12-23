"""Comprueba las prácticas del repositorio: las soluciones pasan y los enunciados fallan.

Uso, desde la carpeta del repositorio, con la base del proyecto construida:

    uv run python comprobar.py

Ejecuta cada solución de `<módulo>/practicas/soluciones/` contra la base del
proyecto y compara su resultado con el de la lista `ESPERADO`. Después ejecuta
cada enunciado de `<módulo>/practicas/practica_N.sql` y comprueba que falla,
como tiene que ser hasta que lo resuelves.
"""

import sys
from datetime import date, datetime
from pathlib import Path

import duckdb

AQUI = Path(__file__).resolve().parent
BASE = AQUI / "proyecto-brujula" / "tienda.duckdb"

ESPERADO = {
    "01-fundamentos/practica_1.sql": [
        ('Cancelado', 230),
        ('Devuelto', 278),
        ('Entregado', 5765),
    ],
    "01-fundamentos/practica_2.sql": [
        ('Cancelado', 34078.9),
        ('Devuelto', 45878.75),
        ('Entregado', 820809.4),
    ],
    "02-instalacion-entorno/practica_1.sql": [
        (6273, 13109, 12638),
    ],
    "02-instalacion-entorno/practica_2.sql": [
        ('clientes',),
        ('lineas_pedido',),
        ('opiniones',),
        ('pedidos',),
        ('productos',),
        ('ventas',),
    ],
    "03-modelos/practica_1.sql": [
        ('cancelado', 34078.9),
        ('devuelto', 45878.75),
        ('entregado', 820809.4),
    ],
    "03-modelos/practica_2.sql": [
        ('Madrid', 282),
        ('Barcelona', 259),
        ('Valencia', 120),
        ('Sevilla', 111),
        ('Bilbao', 98),
    ],
    "04-tests-documentacion/practica_1.sql": [],
    "04-tests-documentacion/practica_2.sql": [
        (2024, 2867),
        (2025, 3406),
    ],
    "05-macros-jinja/practica_1.sql": [
        (128857.0, 63220.0, 251397.0),
    ],
    "05-macros-jinja/practica_2.sql": [
        (489197.55,),
    ],
    "06-seeds-sources/practica_1.sql": [
        (False, 1831, 123631.32),
        (True, 10807, 743057.15),
    ],
    "06-seeds-sources/practica_2.sql": [
        (36,),
    ],
    "07-avanzado/practica_1.sql": [
        (5765, 820809.4),
    ],
    "07-avanzado/practica_2.sql": [
        (329, 44908.7),
    ],
    "08-produccion/practica_1.sql": [
        (731, '2024-01-01', '2025-12-31'),
    ],
    "08-produccion/practica_2.sql": [
        (3, 100.0),
    ],
}

MODULOS = sorted({ruta.split("/")[0] for ruta in ESPERADO})


def ruta_solucion(ruta):
    modulo, fichero = ruta.split("/")
    return AQUI / modulo / "practicas" / "soluciones" / fichero.replace(".sql", "_resuelta.sql")


def normalizar(filas):
    """Convierte cada fila en una tupla comparable: decimales redondeados y
    fechas como texto."""
    salida = []
    for fila in filas:
        celdas = []
        for celda in fila:
            if type(celda).__name__ == "Decimal":
                celda = float(celda)
            if isinstance(celda, (date, datetime)):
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


def ejecutar(con, ruta):
    sql = ruta.read_text(encoding="utf-8")
    return normalizar(con.execute(sql).fetchall())


def main():
    if not BASE.exists():
        sys.exit(
            "Falta la base del proyecto. Ejecuta antes uv run duckdb -no-init -f "
            "cargar.sql en proyecto-brujula/ y uv run dbt build."
        )
    con = duckdb.connect(str(BASE), read_only=True)
    fallos = 0
    for modulo in MODULOS:
        print(f"== {modulo}")
        for ruta, esperado in sorted(ESPERADO.items()):
            if not ruta.startswith(modulo + "/"):
                continue
            solucion = ruta_solucion(ruta)
            try:
                obtenido = ejecutar(con, solucion)
            except Exception as error:
                fallos += 1
                print(f"  FAIL {solucion.name}: no se ejecuta ({error})")
                continue
            if iguales(obtenido, esperado):
                print(f"  OK   {solucion.name}")
            else:
                fallos += 1
                print(f"  FAIL {solucion.name}")
                print(f"    esperado: {esperado}")
                print(f"    obtenido: {obtenido}")
            enunciado = AQUI / ruta
            try:
                obtenido = ejecutar(con, enunciado)
            except Exception:
                print(f"  OK   {enunciado.name} falla, como debe hasta resolverla")
                continue
            fallos += 1
            print(f"  FAIL {enunciado.name} ya pasa sin resolverla: {obtenido}")
    con.close()
    if fallos:
        sys.exit(f"{fallos} comprobaciones no cuadran")
    print("Todas las comprobaciones cuadran")


if __name__ == "__main__":
    main()
