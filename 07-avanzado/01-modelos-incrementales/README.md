# Cargar solo lo nuevo

Las órdenes que simulan tres noches de datos en la lección de modelos
incrementales. El modelo que prueban es `models/marts/fct_pedidos.sql`, ya en
[`proyecto-brujula/`](../../proyecto-brujula/).

| Fichero | Qué hace |
|---|---|
| `noche1.sql` | Aparta los pedidos desde el 19 de diciembre y devuelve hasta el 21 |
| `noche2.sql` | Devuelve los pedidos del 22 al 25 y marca el 56122 como entregado |
| `noche3.sql` | Devuelve los pedidos que quedan de diciembre |
| `comprobar.sql` | Cuenta lo que hay en la tabla y busca pedidos entregados que falten |

Se ejecutan en orden, con la base del proyecto cargada y el modelo ya
construido. La primera noche reconstruye la tabla entera; las otras dos solo
añaden lo que llega:

```bash
cd proyecto-brujula
uv run duckdb -no-init tienda.duckdb -f ../07-avanzado/01-modelos-incrementales/noche1.sql
uv run dbt run --select fct_pedidos --full-refresh
uv run duckdb -no-init tienda.duckdb -f ../07-avanzado/01-modelos-incrementales/noche2.sql
uv run dbt run --select fct_pedidos
uv run duckdb -no-init tienda.duckdb -f ../07-avanzado/01-modelos-incrementales/comprobar.sql
```

Después de la segunda noche la comprobación encuentra un pedido que falta, el
56122: la lección lo explica y lo arregla con una ventana de siete días en el
filtro del modelo. Con esa ventana, y tras la tercera noche, la tabla cuadra con
la fuente y la última consulta de `comprobar.sql` no devuelve filas:

```bash
uv run duckdb -no-init tienda.duckdb -f ../07-avanzado/01-modelos-incrementales/noche3.sql
uv run dbt run --select fct_pedidos
uv run duckdb -no-init tienda.duckdb -f ../07-avanzado/01-modelos-incrementales/comprobar.sql
```

Estos ficheros no se ejecutan en el flujo de comprobación del repositorio:
cambian los datos en crudo y dejarían mal el resto de las prácticas.