# SQL from scratch: PostgreSQL, MariaDB, SQL Server and Oracle

> 🎬 You can find the videos of the course “SQL from scratch” at [Skillshore.co](https://skillshore.co/en/courses/sql/1) and in [this YouTube playlist](https://www.youtube.com/watch?v=SbV-eUmaHso&list=PLTVr11RroEA8). The videos are in Spanish. The course uses its own practice database; this repository is extra practice with the `skillshore_shop` store on four engines.

Fourteen hands-on lessons on a single sample database (the `skillshore_shop` online shop), written for four engines. Same lessons, same data, same folders.

## Pick your engine

| Engine | Folder | Test status |
| --- | --- | --- |
| PostgreSQL | [`postgresql/`](postgresql) | Tested on PostgreSQL 16 |
| MariaDB | [`mariadb/`](mariadb) | Tested on MariaDB 10.11 (notes for MySQL 8) |
| SQL Server (T-SQL) | [`sqlserver/`](sqlserver) | **Untested** |
| Oracle | [`oracle/`](oracle) | **Untested** |

The differences between engines are in [`DIALECTS.md`](DIALECTS.md). If a script fails on your version, open an issue with the error message.

## Topics

Create the database, tables, relationships, CRUD, indexes, queries, operators, `INNER`/`LEFT`/`RIGHT`/`FULL OUTER JOIN`, grouping, `HAVING`, `ROLLUP`/`CUBE`, CTEs, views and stored procedures.
