# SQL from scratch: PostgreSQL, MySQL, SQL Server and Oracle

Fourteen hands-on lessons on a single sample database (the `skillshore_shop` online shop), written for four engines. Same lessons, same data, same folders.

## Pick your engine

| Engine | Folder | Test status |
| --- | --- | --- |
| PostgreSQL | [`postgresql/`](postgresql) | Tested on PostgreSQL 16 |
| MySQL | [`mysql/`](mysql) | Tested on MariaDB 10.11; not on real MySQL 8 (see its README) |
| SQL Server (T-SQL) | [`sqlserver/`](sqlserver) | **Untested** |
| Oracle | [`oracle/`](oracle) | **Untested** |

The differences between engines are in [`DIALECTS.md`](DIALECTS.md). If a script fails on your version, open an issue with the error message.

## Topics

Create the database, tables, relationships, CRUD, indexes, queries, operators, `INNER`/`LEFT`/`RIGHT`/`FULL OUTER JOIN`, grouping, `HAVING`, `ROLLUP`/`CUBE`, CTEs, views and stored procedures.
