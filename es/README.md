# SQL desde cero: PostgreSQL, MySQL, SQL Server y Oracle

Catorce lecciones prácticas con una sola base de datos de ejemplo (la tienda online `skillshore_shop`), escritas para cuatro motores. Mismas lecciones, mismos datos, mismas carpetas.

## Elige tu motor

| Motor | Carpeta | Estado de las pruebas |
| --- | --- | --- |
| PostgreSQL | [`postgresql/`](postgresql) | Probado en PostgreSQL 16 |
| MySQL | [`mysql/`](mysql) | Probado en MariaDB 10.11; no en MySQL 8 real (ver su README) |
| SQL Server (T-SQL) | [`sqlserver/`](sqlserver) | **Sin probar** |
| Oracle | [`oracle/`](oracle) | **Sin probar** |

Las diferencias entre motores están en [`DIALECTS.md`](DIALECTS.md). Si un script falla en tu versión, abre un *issue* con el mensaje de error.

## Temas

Crear la base de datos, tablas, relaciones, CRUD, índices, consultas, operadores, `INNER`/`LEFT`/`RIGHT`/`FULL OUTER JOIN`, agrupaciones, `HAVING`, `ROLLUP`/`CUBE`, CTE, vistas y procedimientos almacenados.
