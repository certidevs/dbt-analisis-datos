# Prácticas del módulo 2

Dos consultas SQL nuevas sobre los modelos del proyecto, distintas de las
lecciones y de los retos evaluables del curso. El enunciado está al principio
de cada fichero y el resultado esperado, escrito; si tu consulta no da esas
cifras, aún no está resuelta.

| Práctica | Qué se practica | Ejecutar |
|---|---|---|
| `practica_1.sql` | Agrupar por mes desde el hecho de pedidos | `duckdb proyecto-brujula/tienda.duckdb -c ".read 02-modelos-utiles/practicas/practica_1.sql"` |
| `practica_2.sql` | Unir hechos y dimensiones para comparar combinaciones | `duckdb proyecto-brujula/tienda.duckdb -c ".read 02-modelos-utiles/practicas/practica_2.sql"` |

Las soluciones están en `soluciones/`. Con el proyecto construido
(`dbt build`), sus resultados se comprueban con:

```bash
uv run python 02-modelos-utiles/practicas/comprobar.py
```
