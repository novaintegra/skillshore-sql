# SQL desde cero con MariaDB

Quince lecciones prácticas con una sola base de datos: la tienda online `skillshore_shop`. Cada carpeta tiene un archivo `lesson.sql` y un `README.md` con ejercicios.

> Probado: las 15 lecciones se ejecutaron completas, en orden, en MariaDB 10.11. Para MySQL 8 hay unas pocas diferencias (ver la sección al final y [`../DIALECTS.md`](../DIALECTS.md)); esa versión no se probó.

## Requisitos

- MariaDB 10.11 o superior y el cliente `mariadb` (también sirven HeidiSQL, DBeaver o la extensión de MariaDB/MySQL para VS Code).
- Un usuario con permiso para crear bases de datos (por ejemplo `root`).

## Cómo se usa

Ejecuta las lecciones **en orden**, porque cada una se apoya en la anterior:

```bash
mariadb -u root -p < 01-create-database/lesson.sql
mariadb -u root -p < 02-tables/lesson.sql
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
| 15 | [Funciones de ventana](15-window-functions) |

## Si usas MySQL 8

Casi todo funciona igual. Cambia esto: en la lección 5 la variable es `cte_max_recursion_depth` (no `max_recursive_iterations`); en la lección 11 puedes usar `GROUPING()` con `WITH ROLLUP`; el código de error de una violación de `CHECK` es 3819 (en MariaDB, 4025). No probamos MySQL 8.

## Otros motores

Mismas lecciones y mismos datos en los demás motores. Diferencias: [`../DIALECTS.md`](../DIALECTS.md).
