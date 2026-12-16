# Prácticas del módulo 1

Dos consultas SQL nuevas con los datos de Brújula, distintas de las lecciones
y de los retos evaluables del curso. El enunciado está al principio de cada
fichero y el resultado esperado, escrito; si tu consulta no da esas cifras,
aún no está resuelta.

| Práctica | Qué se practica | Ejecutar |
|---|---|---|
| `practica_1.sql` | Unir pedidos y líneas y filtrar por estado y periodo | `duckdb proyecto-brujula/tienda.duckdb -c ".read 01-primer-proyecto/practicas/practica_1.sql"` |
| `practica_2.sql` | Contar clientes por ciudad | `duckdb proyecto-brujula/tienda.duckdb -c ".read 01-primer-proyecto/practicas/practica_2.sql"` |

Las soluciones están en `soluciones/`. Con la base cargada, sus resultados se
comprueban con:

```bash
uv run python 01-primer-proyecto/practicas/comprobar.py
```
