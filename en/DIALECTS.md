# Differences between engines

This table summarizes what changes between the lesson versions. PostgreSQL was fully tested; MariaDB was tested on version 10.11; SQL Server and Oracle were **not tested**. Check each point against your version's documentation.

| Topic | PostgreSQL | MariaDB | SQL Server (T-SQL) | Oracle |
| --- | --- | --- | --- | --- |
| Database | `CREATE DATABASE` | `CREATE DATABASE` | `CREATE DATABASE` + `GO` | A user is a schema: `CREATE USER` |
| Auto-number | `GENERATED ALWAYS AS IDENTITY` | `AUTO_INCREMENT` | `IDENTITY(1,1)` | `GENERATED ALWAYS AS IDENTITY` (12c+) |
| Text | `VARCHAR` | `VARCHAR` | `NVARCHAR` + `N'...'` | `VARCHAR2` |
| Limit rows | `LIMIT 3` | `LIMIT 3` | `TOP 3` or `OFFSET ... FETCH` | `FETCH FIRST 3 ROWS ONLY` |
| Table alias | `FROM t AS x` | `FROM t AS x` | `FROM t AS x` | `FROM t x` (no `AS`) |
| `FULL OUTER JOIN` | Yes | No: `LEFT JOIN` + `UNION` + `RIGHT JOIN` | Yes | Yes |
| Alias in `GROUP BY` | Yes | Yes | No: repeat the expression | No: repeat the expression |
| `ROLLUP` / `CUBE` / `GROUPING SETS` | Yes | Only `WITH ROLLUP`; `CUBE` is emulated with `UNION` | Yes | Yes |
| Recursive CTE | `WITH RECURSIVE` | `WITH RECURSIVE` | `WITH` | `WITH` (with a column list) or `CONNECT BY` |
| Window functions (`OVER`) | Yes | Yes, since 10.2 | Yes; `ROWS` frame and `LAG`/`LEAD` since 2012 | Yes |
| Materialized view | `MATERIALIZED VIEW` | Not available: reloaded table | Indexed view (limited): a reloaded table is used | `MATERIALIZED VIEW` |
| Return modified rows | `RETURNING` | Only on `INSERT` and `DELETE` | `OUTPUT inserted.*` | `RETURNING ... INTO` (PL/SQL) |
| Procedures | `plpgsql` + `CALL` | `DELIMITER //` + `CALL` | `CREATE OR ALTER PROCEDURE` + `EXEC` | PL/SQL + `/` |
| Raise an error | `RAISE EXCEPTION` | `SIGNAL SQLSTATE` | `THROW` | `RAISE_APPLICATION_ERROR` |
| Case-insensitive match | `ILIKE` | by default | by default | `LOWER(col) LIKE ...` |
| Date to text | `to_char(d, 'YYYY-MM')` | `DATE_FORMAT(d, '%Y-%m')` | `FORMAT(d, 'yyyy-MM')` | `TO_CHAR(d, 'YYYY-MM')` |
| Execution plan | `EXPLAIN ANALYZE` | `EXPLAIN` | `SET STATISTICS IO ON` | `EXPLAIN PLAN` + `DBMS_XPLAN` |
| Query without a table | `SELECT 1` | `SELECT 1` | `SELECT 1` | `SELECT 1 FROM dual` |

## If you use MySQL 8 instead of MariaDB

The `mariadb/` lessons were tested on MariaDB 10.11. MySQL 8 was not tested; these are the differences we know of:

- The variable in lesson 5 is `cte_max_recursion_depth` in MySQL and `max_recursive_iterations` in MariaDB.
- `GROUPING()` with `WITH ROLLUP` exists in MySQL 8 but not in MariaDB.
- A `CHECK` violation error code is 3819 in MySQL and 4025 in MariaDB.
- MySQL has no `RETURNING` on any statement.
