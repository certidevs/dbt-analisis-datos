# dbt-analisis-datos

Código, datos y prácticas del curso **dbt para análisis de datos** de
[CertiDevs](https://certidevs.com/itinerarios/data-analytics/), uno de los
repositorios que acompañan a la carrera de Data Analytics.

Aquí está el material de trabajo del curso: el proyecto dbt terminado con sus
datos de Brújula, los ficheros de algunas lecciones y algún extra para
practicar. **No sustituye al curso**: las explicaciones, las capturas y los
retos evaluables están en el campus.

## Cómo empezar

Necesitas [uv](https://docs.astral.sh/uv/) y [VS Code](https://code.visualstudio.com/).
Desde esta carpeta:

```bash
# Crea el entorno e instala dbt y DuckDB
uv sync

# Descarga y descomprime los datos de Brújula en datos/
uv run python datos/descargar.py

# Crea la base con las tablas en crudo y construye el proyecto
cd proyecto-brujula
uv run duckdb -no-init -f cargar.sql
uv run dbt deps
uv run dbt build
```

Abre la carpeta en VS Code. Si instalas una extensión de dbt, verás el linaje
de los modelos sin salir del editor. Los datos no se suben al repositorio: se
descargan, porque son grandes y siempre salen iguales.

## Qué hay dentro

| Módulo | Lecciones | Carpeta |
|---|---|---|
| 1. Fundamentos | 4 | [`01-fundamentos`](01-fundamentos/) |
| 2. Instalación y entorno | 4 | [`02-instalacion-entorno`](02-instalacion-entorno/) |
| 3. Modelos | 5 | [`03-modelos`](03-modelos/) |
| 4. Tests y documentación | 5 | [`04-tests-documentacion`](04-tests-documentacion/) |
| 5. Macros y Jinja | 4 | [`05-macros-jinja`](05-macros-jinja/) |
| 6. Seeds y sources | 3 | [`06-seeds-sources`](06-seeds-sources/) |
| 7. Avanzado | 5 | [`07-avanzado`](07-avanzado/) |
| 8. Producción | 6 | [`08-produccion`](08-produccion/) |

El proyecto dbt completo está en [`proyecto-brujula/`](proyecto-brujula/). Es
uno solo, el que descargas con el curso, con lo que escribe cada lección ya
puesto en su sitio. Su `README` trae la tabla de qué fichero sale de qué
lección.

### Módulo 1. Fundamentos

Las cuatro lecciones montan un proyecto mínimo desde cero, así que no llevan
carpeta: ese proyecto es el que ya tienes en `proyecto-brujula/`.

| Lección | Qué lleva |
|---|---|
| Introducción a dbt | `cargar.sql`, `dbt_project.yml` y `profiles.yml` |
| ELT vs ETL | La carga a las tablas en crudo y un primer modelo por canal |
| Analytics engineering | El trabajo en una rama con `dbt build --select` |
| dbt Core vs dbt Cloud | No escribe ficheros |

### Módulo 2. Instalación y entorno

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Instalar dbt y crear el proyecto | | `cargar.sql`, `dbt_project.yml` y `profiles.yml` |
| dbt en Docker | [`02-docker`](02-instalacion-entorno/02-docker/) | El `Dockerfile`, el `docker-compose.yml` y el perfil |
| profiles.yml y conexión al warehouse | [`03-profiles-conexion`](02-instalacion-entorno/03-profiles-conexion/) | Un `profiles.example.yml` con los warehouses de pago |
| Primer proyecto con dbt | | No añade ficheros nuevos |

### Módulo 3. Modelos

Las cinco lecciones escriben en el proyecto: los modelos `stg_`, el intermedio
y los hechos y dimensiones. Además llevan
[`chuleta.md`](03-modelos/chuleta.md) con la sintaxis de un modelo.

### Módulo 4. Tests y documentación

Las cinco lecciones escriben en el proyecto: los YAML de descripciones y
pruebas, las pruebas singulares y de aserción, y el contrato de `dim_canales`.

### Módulo 5. Macros y Jinja

Las cuatro lecciones escriben en el proyecto: las macros, los modelos que las
usan, los paquetes y sus pruebas. Además llevan
[`chuleta.md`](05-macros-jinja/chuleta.md) con la sintaxis de Jinja.

### Módulo 6. Seeds y sources

Las tres lecciones escriben en el proyecto: el seed con su YAML, la frescura y
las pruebas de las fuentes.

### Módulo 7. Avanzado

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Cargar solo lo nuevo | [`01-modelos-incrementales`](07-avanzado/01-modelos-incrementales/) | Las tres noches simuladas y su comprobación |
| Historial de cambios con snapshots | | `snapshots/precios.yml` |
| Hooks en dbt | | Los hooks del proyecto y la macro que los registra |
| Materializaciones personalizadas | | La macro de la materialización `parquet_export` |
| Exposures en dbt | | La exposición del informe de dirección |

El módulo lleva además [`chuleta.md`](07-avanzado/chuleta.md).

### Módulo 8. Producción

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Revisar cambios en equipo | | El destino `revision`, el `.sqlfluff` y el check de descripciones |
| Gestión de entornos | | Los destinos y `macros/generate_schema_name.sql` |
| CI/CD con GitHub Actions | [`03-cicd-github-actions`](08-produccion/03-cicd-github-actions/) | El flujo que valida cada pull request |
| Slim CI en dbt | | No añade ficheros: selecciona con `state:modified+` |
| Jobs programados con dbt Core | [`05-cloud-jobs`](08-produccion/05-cloud-jobs/) | El flujo programado y `resultados.py` |
| Buenas prácticas de despliegue | [`06-despliegue-buenas-practicas`](08-produccion/06-despliegue-buenas-practicas/) | Los dos scripts y la macro de publicar |

### Prácticas y chuletas

Cada módulo termina con su carpeta `practicas/`: prácticas nuevas, distintas de
las de la lección y de sus retos, con el enunciado al principio y una
comprobación al final que falla hasta que las resuelves. Su solución está en
`soluciones/`.

| Módulo | Prácticas | Además |
|---|---|---|
| 1. Fundamentos | [`practicas/`](01-fundamentos/practicas/) | |
| 2. Instalación y entorno | [`practicas/`](02-instalacion-entorno/practicas/) | [`02-docker`](02-instalacion-entorno/02-docker/) y [`03-profiles-conexion`](02-instalacion-entorno/03-profiles-conexion/) |
| 3. Modelos | [`practicas/`](03-modelos/practicas/) | [`chuleta.md`](03-modelos/chuleta.md) |
| 4. Tests y documentación | [`practicas/`](04-tests-documentacion/practicas/) | |
| 5. Macros y Jinja | [`practicas/`](05-macros-jinja/practicas/) | [`chuleta.md`](05-macros-jinja/chuleta.md) |
| 6. Seeds y sources | [`practicas/`](06-seeds-sources/practicas/) | |
| 7. Avanzado | [`practicas/`](07-avanzado/practicas/) | [`chuleta.md`](07-avanzado/chuleta.md) |
| 8. Producción | [`practicas/`](08-produccion/practicas/) | Los flujos y los scripts de las lecciones |

## Cómo se ejecuta el código

El proyecto se construye con `uv run dbt build` desde `proyecto-brujula/`:
construye los modelos, ejecuta las pruebas, el snapshot y el check. Las
consultas de las prácticas se ejecutan desde la raíz del repositorio, sobre la
misma base:

```bash
uv run duckdb -no-init proyecto-brujula/tienda.duckdb -f 03-modelos/practicas/practica_1.sql
```

Y todas las soluciones a la vez, con lo que el flujo comprueba:

```bash
uv run python comprobar.py
```

Cuatro detalles antes de ejecutar:

- **Las rutas de los datos.** En el curso los CSV están en `datos/`, al lado
  del proyecto. Aquí están un nivel arriba, así que `cargar.sql` los busca en
  `../datos/`. Las órdenes de dbt se ejecutan dentro de `proyecto-brujula/`,
  donde está el `profiles.yml`.
- **Las prácticas se rellenan a mano.** El flujo comprueba de que las soluciones
  cuadran y de que los enunciados siguen fallando; lo que escribas tú lo miras
  con tus ojos.
- **La frescura falla con estos datos, a propósito.** `dbt build` no la ejecuta;
  `dbt source freshness` sí.
- **Los ficheros que necesitan Docker, una cuenta de warehouse o un `cron` no se
  ejecutan aquí.** Sus carpetas dicen cómo usarlos.

Ningún ejemplo de este repositorio llama a un modelo de lenguaje, así que
ninguno gasta saldo. El flujo de comprobación tampoco: instala, descarga los
datos, construye el proyecto y comprueba las prácticas.

El flujo está en [`.github/workflows/comprobar.yml`](.github/workflows/comprobar.yml).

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

El proyecto usa los seis primeros; el zip trae los otros dos por si las
prácticas los necesitan.

## Lo que no está aquí

Las lecciones del curso, sus vídeos y sus capturas; los retos evaluables, con
sus plantillas y sus soluciones; y los ejercicios de proyecto del curso. Eso
está en el campus, en el [itinerario de Data Analytics](https://certidevs.com/itinerarios/data-analytics/).

## Licencia

El código se publica con la licencia [MIT](LICENSE), titular CertiDevs. Úsalo,
cópialo y adáptalo.
