# dbt-analisis-datos

Código, datos y prácticas del curso **dbt para análisis de datos** de
[CertiDevs](https://certidevs.com/itinerarios/data-analytics/), uno de los
repositorios que acompañan a la carrera de Data Analytics.

Aquí está el material de trabajo del curso: el proyecto dbt terminado con sus
datos de Brújula, los ficheros que añade o cambia cada lección y algún extra
para practicar. **No sustituye al curso**: las explicaciones, las capturas y
los retos evaluables están en el campus.

## Cómo empezar

Necesitas [uv](https://docs.astral.sh/uv/), el cliente de
[DuckDB](https://duckdb.org/) y [VS Code](https://code.visualstudio.com/).
Desde esta carpeta:

```bash
# Crea el entorno e instala dbt y DuckDB
uv sync

# Descarga y descomprime los datos de Brújula en datos/
uv run python datos/descargar.py

# Crea la base proyecto-brujula/tienda.duckdb con las tablas en crudo
uv run python proyecto-brujula/cargar.py

# Descarga los paquetes de dbt y construye modelos, pruebas y snapshot
cd proyecto-brujula
uv run dbt deps
uv run dbt build
```

Para mirar la base: `duckdb tienda.duckdb -ui`. Para la documentación:
`uv run dbt docs generate` y `uv run dbt docs serve --no-open`.

## Qué hay dentro

| Módulo | Lecciones | Carpeta |
|---|---|---|
| 1. De consultas sueltas a modelos | 4 | [`01-primer-proyecto`](01-primer-proyecto/) |
| 2. Modelos para los informes | 4 | [`02-modelos-utiles`](02-modelos-utiles/) |
| 3. Datos en los que se confía | 4 | [`03-confianza`](03-confianza/) |

El proyecto dbt completo está en [`proyecto-brujula/`](proyecto-brujula/), en
el estado en que lo dejan las últimas lecciones: las tres capas, la macro del
importe, el modelo incremental, las pruebas, el snapshot y la documentación.
Su `README` explica qué lleva y cómo ejecutarlo.

En cada carpeta de lección hay **solo los ficheros que esa lección añade o
cambia**, con un `README` que dice dónde van y qué órdenes se usan. El
proyecto no se copia en cada lección: se aplica encima del que ya tienes.

### Módulo 1. De consultas sueltas a modelos

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Una sola definición de venta | `01-una-definicion` | `cargar.sql`, los dos YAML y el primer modelo con sus pruebas |
| Instalar dbt y crear el proyecto | `02-crear-proyecto` | `cargar.sql`, `dbt_project.yml` y `profiles.yml` |
| Fuentes y primera limpieza | `03-fuentes-staging` | `fuentes.yml` y los cinco modelos `stg_` |
| Modelos que dependen de otros | `04-ref-dependencias` | `fct_pedidos.sql` con `ref()` |

### Módulo 2. Modelos para los informes

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Capas, hechos y dimensiones | `01-capas` | El intermedio, los hechos, las dimensiones y las capas en el YAML |
| Vista, tabla o efímero | `02-materializaciones` | `comparar.sql` y el intermedio efímero |
| Cargar solo lo nuevo | `03-incremental` | `fct_pedidos.sql` incremental y las noches simuladas |
| Reglas compartidas con macros | `04-macros` | Las macros, el resumen por canal, los paquetes y `chuleta.md` |

### Módulo 3. Datos en los que se confía

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Pruebas de datos y de lógica | `01-pruebas` | `pruebas.yml` y la prueba del total |
| Frescura e historial de cambios | `02-frescura` | `fuentes.yml` con frescura y el snapshot |
| Documentación y linaje | `03-documentacion` | `documentacion.yml` |
| Revisar cambios en equipo | `04-revision` | Los tres destinos, el check y el flujo de Actions |

Cada módulo termina con una carpeta
[`practicas/`](01-primer-proyecto/practicas/) con prácticas nuevas y sus
soluciones. El enunciado de cada práctica está al principio del fichero y el
resultado esperado, escrito; `comprobar.py` de cada módulo comprueba las
soluciones contra la base del proyecto.

## Cómo se ejecuta el código

El proyecto terminado se construye con `uv run dbt build` desde
`proyecto-brujula/`: construye los 12 modelos, ejecuta las pruebas de datos,
la prueba unitaria, el snapshot y el check de descripciones. Las consultas de
las prácticas se ejecutan con el cliente de DuckDB sobre la misma base:

```bash
duckdb proyecto-brujula/tienda.duckdb -c ".read 01-primer-proyecto/practicas/practica_1.sql"
```

Detalles que conviene saber antes de ejecutar:

- **Las rutas de los datos.** En el curso los CSV están en `datos/`, al lado
  del proyecto. Aquí están dos niveles arriba: `cargar.sql` los busca en
  `../datos/` y `cargar.py` calcula la ruta desde su propio fichero.
- **La carga se ejecuta una vez sobre una base nueva.** `cargar.py` borra la
  base anterior si existe.
- **La frescura falla con estos datos, a propósito.** Los pedidos terminan el
  31 de diciembre de 2025 y la comprobación espera datos de hace menos de dos
  días. `dbt build` no la ejecuta; `dbt freshness` sí, y ese fallo es el que
  enseña la lección.
- **Las prácticas se rellenan a mano.** La CI comprueba de que las soluciones
  cuadran con `comprobar.py`; lo que rellenes tú, lo miras con tus ojos.

El flujo de comprobación está en
[`.github/workflows/comprobar.yml`](.github/workflows/comprobar.yml): instala
las bibliotecas, descarga los datos, carga la base, ejecuta `dbt deps` y
`dbt build` sobre el proyecto terminado y comprueba las soluciones de las
prácticas.

## Los datos: Brújula

Brújula es una tienda de material de montaña que no existe. Los datos son
inventados y van de enero de 2024 a diciembre de 2025. `datos/LEEME.txt`, que
trae el zip, explica qué hay en cada fichero.

| Fichero | Qué es |
|---|---|
| `pedidos.csv` | Un pedido por fila: cliente, fecha, canal y estado |
| `lineas_pedido.csv` | Los productos de cada pedido |
| `productos.csv` | Catálogo: categoría, precio y coste |
| `clientes.csv` | Clientes: ciudad, fecha de alta y captación |
| `opiniones.csv` | Puntuación de 1 a 5 de algunos pedidos |
| `ventas.csv` | Dos años de ventas, una fila por producto vendido |
| `ventas_semana.csv` | Una semana de ventas, una fila por producto vendido |
| `exportacion_pedidos.csv` | Una exportación sin limpiar, con sus errores |

El proyecto usa los cinco primeros; el zip trae los otros tres por si las
prácticas los necesitan.

## Lo que no está aquí

Las lecciones del curso, sus vídeos y sus capturas; los retos evaluables, con
sus plantillas y sus soluciones; y el proyecto final del curso. Eso está en el
campus, en el [itinerario de Data Analytics](https://certidevs.com/itinerarios/data-analytics/).

## Licencia

El código se publica con la licencia [MIT](LICENSE), titular CertiDevs. Úsalo,
cópialo y adáptalo.