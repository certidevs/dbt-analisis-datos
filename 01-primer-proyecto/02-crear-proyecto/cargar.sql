ATTACH 'tienda.duckdb' AS t (STORAGE_VERSION 'v1.4.0');
CREATE SCHEMA t.crudo;
CREATE TABLE t.crudo.pedidos AS FROM 'datos/pedidos.csv';
CREATE TABLE t.crudo.lineas_pedido AS FROM 'datos/lineas_pedido.csv';
CREATE TABLE t.crudo.productos AS FROM 'datos/productos.csv';
CREATE TABLE t.crudo.clientes AS FROM 'datos/clientes.csv';
CREATE TABLE t.crudo.opiniones AS FROM 'datos/opiniones.csv';
