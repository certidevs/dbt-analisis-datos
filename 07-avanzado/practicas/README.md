# Prácticas del módulo 7

Dos consultas sobre el modelo incremental, para comprobar lo que ha cargado.
El enunciado está al principio de cada fichero, el resultado esperado escrito
debajo y, al final, una comprobación que para con un error hasta que la
consulta cuadra.

| Práctica | Qué se practica |
|---|---|
| [`practica_1.sql`](practica_1.sql) | Comprobar un modelo incremental |
| [`practica_2.sql`](practica_2.sql) | Filtrar por fecha sobre un incremental |

Ejecuta una práctica desde la carpeta del repositorio, con el proyecto
construido:

```bash
uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 07-avanzado/practicas/practica_1.sql
```

Su solución está en [`soluciones/`](soluciones/).
