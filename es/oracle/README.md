# SQL desde cero con Oracle

Quince lecciones prácticas con una sola base de datos: la tienda online `skillshore_shop`. Cada carpeta tiene un archivo `lesson.sql` y un `README.md` con ejercicios.

> **Sin probar:** estos scripts se escribieron siguiendo la documentación de Oracle, pero no se ejecutaron en una base Oracle real. Si encuentras un error, abre un *issue*.

## Requisitos

- Oracle Database 19c o superior (Oracle Free o XE son gratuitas) y `sqlplus` (SQL Developer o SQLcl también sirven). Las lecciones asumen Oracle Free (`FREEPDB1`); con XE 21c usa `XEPDB1`.
- Un usuario administrador (`system`) solo para la lección 1; las demás usan el usuario `skillshore_shop` (contraseña `skillshore`, solo para practicar).

## Cómo se usa

Ejecuta las lecciones **en orden**, porque cada una se apoya en la anterior:

```bash
sqlplus system/<password>@localhost/FREEPDB1 @01-create-database/lesson.sql
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @02-tables/lesson.sql
# ...
```

O todas de una vez con `run-all` (ver los scripts de esta carpeta). Esto borra y recrea el usuario `skillshore_shop`.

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

## Otros motores

Mismas lecciones y mismos datos en los demás motores. Diferencias: [`../DIALECTS.md`](../DIALECTS.md).
