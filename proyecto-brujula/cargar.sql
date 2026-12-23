-- Crea la base tienda.duckdb con las tablas en crudo, a partir de los CSV.
-- Ejecútala desde la carpeta del proyecto:
--
--     cd proyecto-brujula && uv run duckdb -no-init -f cargar.sql
--
-- En el curso los CSV están en datos/, al lado de este fichero; aquí están un
-- nivel arriba.
ATTACH 'tienda.duckdb' AS t (STORAGE_VERSION 'v1.4.0');
CREATE SCHEMA IF NOT EXISTS t.crudo;
CREATE OR REPLACE TABLE t.crudo.ventas AS FROM '../datos/ventas.csv';
CREATE OR REPLACE TABLE t.crudo.pedidos AS FROM '../datos/pedidos.csv';
CREATE OR REPLACE TABLE t.crudo.lineas_pedido AS FROM '../datos/lineas_pedido.csv';
CREATE OR REPLACE TABLE t.crudo.productos AS FROM '../datos/productos.csv';
CREATE OR REPLACE TABLE t.crudo.clientes AS FROM '../datos/clientes.csv';
CREATE OR REPLACE TABLE t.crudo.opiniones AS FROM '../datos/opiniones.csv';
DETACH t;
