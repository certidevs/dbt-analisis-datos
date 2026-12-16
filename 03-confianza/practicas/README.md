# Prácticas del módulo 3

Dos consultas SQL nuevas sobre el snapshot y los datos en crudo, distintas de
las lecciones y de los retos evaluables del curso. El enunciado está al
principio de cada fichero y el resultado esperado, escrito; si tu consulta no
da esas cifras, aún no está resuelta.

| Práctica | Qué se practica | Ejecutar |
|---|---|---|
| `practica_1.sql` | Leer la versión vigente de un snapshot | `duckdb proyecto-brujula/tienda.duckdb -c ".read 03-confianza/practicas/practica_1.sql"` |
| `practica_2.sql` | Contar devueltos por canal en el crudo | `duckdb proyecto-brujula/tienda.duckdb -c ".read 03-confianza/practicas/practica_2.sql"` |

Las soluciones están en `soluciones/`. Con el proyecto construido
(`dbt build`), sus resultados se comprueban con:

```bash
uv run python 03-confianza/practicas/comprobar.py
```
