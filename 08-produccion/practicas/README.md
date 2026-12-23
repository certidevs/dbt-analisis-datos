# Prácticas del módulo 8

Dos revisiones de los modelos antes de publicarlos, con lo que se mira en el
`dbt docs`. El enunciado está al principio de cada fichero, el resultado
esperado escrito debajo y, al final, una comprobación que para con un error
hasta que la consulta cuadra.

| Práctica | Qué se practica |
|---|---|
| [`practica_1.sql`](practica_1.sql) | Revisar la granularidad de una dimensión |
| [`practica_2.sql`](practica_2.sql) | Comprobar que un reparto suma el total |

Ejecuta una práctica desde la carpeta del repositorio, con el proyecto
construido:

```bash
uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 08-produccion/practicas/practica_1.sql
```

Su solución está en [`soluciones/`](soluciones/).
