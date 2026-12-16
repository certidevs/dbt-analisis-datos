-- Crea la base tienda.duckdb con las tablas en crudo a partir de los CSV.
-- Ejecútala una vez desde la carpeta proyecto-brujula/:
--
--     duckdb < cargar.sql
--
-- En Windows PowerShell: duckdb -c ".read cargar.sql". La primera línea pide
-- un formato de almacenamiento compatible con el controlador de dbt. Si la
-- base ya existe, borra el fichero tienda.duckdb antes de volver a ejecutar.

ATTACH 'tienda.duckdb' AS t (STORAGE_VERSION 'v1.4.0');
CREATE SCHEMA t.crudo;
CREATE TABLE t.crudo.pedidos AS FROM '../datos/pedidos.csv';
CREATE TABLE t.crudo.lineas_pedido AS FROM '../datos/lineas_pedido.csv';
CREATE TABLE t.crudo.productos AS FROM '../datos/productos.csv';
CREATE TABLE t.crudo.clientes AS FROM '../datos/clientes.csv';
CREATE TABLE t.crudo.opiniones AS FROM '../datos/opiniones.csv';