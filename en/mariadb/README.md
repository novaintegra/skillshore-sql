# SQL from scratch with MariaDB

Fifteen hands-on lessons on a single database: the `skillshore_shop` online shop. Each folder has a `lesson.sql` file and a `README.md` with exercises.

> Tested: all 15 lessons ran completely, in order, on MariaDB 10.11. MySQL 8 has a few differences (see the section at the end and [`../DIALECTS.md`](../DIALECTS.md)); that version was not tested.

## Requirements

- MariaDB 10.11 or later and the `mariadb` client (HeidiSQL, DBeaver or a MariaDB/MySQL extension for VS Code also work).
- A user allowed to create databases (for example `root`).

## How to use it

Run the lessons **in order**, because each one builds on the previous:

```bash
mariadb -u root -p < 01-create-database/lesson.sql
mariadb -u root -p < 02-tables/lesson.sql
# ...
```

Or all at once with `run-all` (see the scripts in this folder). This drops and recreates the `skillshore_shop` database.

## Lessons

| # | Topic |
| --- | --- |
| 01 | [Create the database](01-create-database) |
| 02 | [Tables](02-tables) |
| 03 | [Relationships (foreign keys)](03-relationships) |
| 04 | [CRUD](04-crud) |
| 05 | [Indexes](05-indexes) |
| 06 | [Queries with SELECT](06-queries) |
| 07 | [Operators](07-operators) |
| 08 | [JOIN: inner, left, right, full outer](08-joins) |
| 09 | [Grouping](09-grouping) |
| 10 | [HAVING](10-having) |
| 11 | [ROLLUP, CUBE, GROUPING SETS](11-cube) |
| 12 | [CTE](12-cte) |
| 13 | [Views](13-views) |
| 14 | [Functions and stored procedures](14-stored-procedures) |
| 15 | [Window functions](15-window-functions) |

## If you use MySQL 8

Almost everything works the same. What changes: in lesson 5 the variable is `cte_max_recursion_depth` (not `max_recursive_iterations`); in lesson 11 you can use `GROUPING()` with `WITH ROLLUP`; the error code for a `CHECK` violation is 3819 (4025 in MariaDB). We did not test MySQL 8.

## Other engines

Same lessons and same data on the other engines. Differences: [`../DIALECTS.md`](../DIALECTS.md).
