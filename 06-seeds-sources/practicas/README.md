# Prácticas del módulo 6

Dos consultas nuevas: el cruce del seed con la fuente y los precios vigentes
del snapshot. El enunciado está al principio de cada fichero, el resultado
esperado escrito debajo y, al final, una comprobación que para con un error
hasta que la consulta cuadra.

| Práctica | Qué se practica |
|---|---|
| [`practica_1.sql`](practica_1.sql) | Cruzar un modelo con un seed |
| [`practica_2.sql`](practica_2.sql) | Leer un snapshot por su columna de vigencia |

Ejecuta una práctica desde la carpeta del repositorio, con el proyecto
construido:

```bash
uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 06-seeds-sources/practicas/practica_1.sql
```

Su solución está en [`soluciones/`](soluciones/).
