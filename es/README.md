# SQL desde cero: PostgreSQL, MariaDB, SQL Server y Oracle

> 🎬 Los videos del curso «SQL desde cero» los encuentras en [Skillshore.co](https://skillshore.co/cursos/sql/1) y en [esta lista de YouTube](https://www.youtube.com/watch?v=SbV-eUmaHso&list=PLTVr11RroEA8). El curso usa su propia base de datos de práctica; este repositorio es práctica adicional con la tienda `skillshore_shop` en cuatro motores.

Catorce lecciones prácticas con una sola base de datos de ejemplo (la tienda online `skillshore_shop`), escritas para cuatro motores. Mismas lecciones, mismos datos, mismas carpetas.

## Elige tu motor

| Motor | Carpeta | Estado de las pruebas |
| --- | --- | --- |
| PostgreSQL | [`postgresql/`](postgresql) | Probado en PostgreSQL 16 |
| MariaDB | [`mariadb/`](mariadb) | Probado en MariaDB 10.11 (para MySQL 8 hay notas) |
| SQL Server (T-SQL) | [`sqlserver/`](sqlserver) | **Sin probar** |
| Oracle | [`oracle/`](oracle) | **Sin probar** |

Las diferencias entre motores están en [`DIALECTS.md`](DIALECTS.md). Si un script falla en tu versión, abre un *issue* con el mensaje de error.

## Temas

Crear la base de datos, tablas, relaciones, CRUD, índices, consultas, operadores, `INNER`/`LEFT`/`RIGHT`/`FULL OUTER JOIN`, agrupaciones, `HAVING`, `ROLLUP`/`CUBE`, CTE, vistas y procedimientos almacenados.
