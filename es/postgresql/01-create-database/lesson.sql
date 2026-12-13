-- Lección 1: crear una base de datos
-- Ejecutar:  psql -U postgres -f lesson.sql

-- Si ya existe de una práctica anterior, la borramos para empezar limpio.
DROP DATABASE IF EXISTS skillshore_shop;

-- Una base de datos es un contenedor de tablas, vistas y procedimientos.
CREATE DATABASE skillshore_shop;

-- \c cambia la conexión a la base nueva (es un comando de psql, no de SQL).
\c skillshore_shop

SELECT current_database() AS base_actual, version();
