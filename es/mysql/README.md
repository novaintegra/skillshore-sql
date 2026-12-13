# SQL desde cero con MySQL

Catorce lecciones prácticas con una sola base de datos: la tienda online `skillshore_shop`. Cada carpeta tiene un archivo `lesson.sql` y un `README.md` con ejercicios.

> Probado en MariaDB 10.11 (compatible con MySQL). **No se probó en MySQL 8 real**: quedan sin verificar la línea `cte_max_recursion_depth`, la consulta con `GROUPING()` y la salida de `EXPLAIN`. MariaDB usa otro nombre para esa variable y no tiene `GROUPING()` con `WITH ROLLUP`; el código del repositorio sigue la sintaxis de MySQL 8. El código de error de un `CHECK` también cambia (3819 en MySQL, 4025 en MariaDB): por eso la lección usa un manejador genérico.

## Requisitos

- MySQL 8.0 o superior y el cliente `mysql` (MySQL Workbench o la extensión de MySQL para VS Code también sirven).
- Un usuario con permiso para crear bases de datos (por ejemplo `root`).

## Cómo se usa

Ejecuta las lecciones **en orden**, porque cada una se apoya en la anterior:

```bash
mysql -u root -p < 01-create-database/lesson.sql
mysql -u root -p < 02-tables/lesson.sql
# ...
```

O todas de una vez con `run-all` (ver los scripts de esta carpeta). Esto borra y recrea la base `skillshore_shop`.

## Lecciones

| # | Tema |
| --- | --- |
| 01 | [Crear la base de datos](01-create-database) |
| 02 | [Tablas](02-tables) |
| 03 | [Relaciones (llaves foráneas)](03-relationships) |
| 04 | [CRUD](04-crud) |
| 05 | [Índices](05-indexes) |
| 06 | [Consultas con SELECT](06-queries) |
| 07 | [Operadores](07-operators) |
| 08 | [JOIN: inner, left, right, full outer](08-joins) |
| 09 | [Agrupaciones](09-grouping) |
| 10 | [HAVING](10-having) |
| 11 | [ROLLUP, CUBE, GROUPING SETS](11-cube) |
| 12 | [CTE](12-cte) |
| 13 | [Vistas](13-views) |
| 14 | [Funciones y procedimientos almacenados](14-stored-procedures) |

## Otros motores

Mismas lecciones y mismos datos en los demás motores. Diferencias: [`../DIALECTS.md`](../DIALECTS.md).
