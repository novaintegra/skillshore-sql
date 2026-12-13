# Diferencias entre motores

Esta tabla resume lo que cambia entre las versiones de las lecciones. PostgreSQL se probó completo; MariaDB se probó en la versión 10.11; SQL Server y Oracle **no se probaron**. Revisa cada punto contra la documentación de tu versión.

| Tema | PostgreSQL | MariaDB | SQL Server (T-SQL) | Oracle |
| --- | --- | --- | --- | --- |
| Base de datos | `CREATE DATABASE` | `CREATE DATABASE` | `CREATE DATABASE` + `GO` | Un usuario es un esquema: `CREATE USER` |
| Autonumérico | `GENERATED ALWAYS AS IDENTITY` | `AUTO_INCREMENT` | `IDENTITY(1,1)` | `GENERATED ALWAYS AS IDENTITY` (12c+) |
| Texto | `VARCHAR` | `VARCHAR` | `NVARCHAR` + `N'...'` | `VARCHAR2` |
| Limitar filas | `LIMIT 3` | `LIMIT 3` | `TOP 3` o `OFFSET ... FETCH` | `FETCH FIRST 3 ROWS ONLY` |
| Alias de tabla | `FROM t AS x` | `FROM t AS x` | `FROM t AS x` | `FROM t x` (sin `AS`) |
| `FULL OUTER JOIN` | Sí | No: `LEFT JOIN` + `UNION` + `RIGHT JOIN` | Sí | Sí |
| Alias en `GROUP BY` | Sí | Sí | No: repetir la expresión | No: repetir la expresión |
| `ROLLUP` / `CUBE` / `GROUPING SETS` | Sí | Solo `WITH ROLLUP`; `CUBE` se simula con `UNION` | Sí | Sí |
| CTE recursiva | `WITH RECURSIVE` | `WITH RECURSIVE` | `WITH` | `WITH` (con lista de columnas) o `CONNECT BY` |
| Funciones de ventana (`OVER`) | Sí | Sí, desde 10.2 | Sí; marco `ROWS` y `LAG`/`LEAD` desde 2012 | Sí |
| Vista materializada | `MATERIALIZED VIEW` | No existe: tabla recargada | Vista indexada (limitada): se usa tabla recargada | `MATERIALIZED VIEW` |
| Devolver filas modificadas | `RETURNING` | Solo en `INSERT` y `DELETE` | `OUTPUT inserted.*` | `RETURNING ... INTO` (PL/SQL) |
| Procedimientos | `plpgsql` + `CALL` | `DELIMITER //` + `CALL` | `CREATE OR ALTER PROCEDURE` + `EXEC` | PL/SQL + `/` |
| Lanzar un error | `RAISE EXCEPTION` | `SIGNAL SQLSTATE` | `THROW` | `RAISE_APPLICATION_ERROR` |
| Ignorar mayúsculas | `ILIKE` | por defecto | por defecto | `LOWER(col) LIKE ...` |
| Fecha a texto | `to_char(d, 'YYYY-MM')` | `DATE_FORMAT(d, '%Y-%m')` | `FORMAT(d, 'yyyy-MM')` | `TO_CHAR(d, 'YYYY-MM')` |
| Plan de ejecución | `EXPLAIN ANALYZE` | `EXPLAIN` | `SET STATISTICS IO ON` | `EXPLAIN PLAN` + `DBMS_XPLAN` |
| Consulta sin tabla | `SELECT 1` | `SELECT 1` | `SELECT 1` | `SELECT 1 FROM dual` |

## Si usas MySQL 8 en lugar de MariaDB

Las lecciones de `mariadb/` se probaron en MariaDB 10.11. MySQL 8 no se probó; estas son las diferencias que conocemos:

- La variable de la lección 5 se llama `cte_max_recursion_depth` en MySQL y `max_recursive_iterations` en MariaDB.
- `GROUPING()` con `WITH ROLLUP` existe en MySQL 8 y no en MariaDB.
- El código de error de un `CHECK` es 3819 en MySQL y 4025 en MariaDB.
- MySQL no tiene `RETURNING` en ninguna sentencia.
