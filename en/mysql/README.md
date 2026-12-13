# SQL from scratch with MySQL

Fourteen hands-on lessons on a single database: the `skillshore_shop` online shop. Each folder has a `lesson.sql` file and a `README.md` with exercises.

> Tested on MariaDB 10.11 (MySQL-compatible). **Not tested on real MySQL 8**: the `cte_max_recursion_depth` line, the `GROUPING()` query and the `EXPLAIN` output remain unverified. MariaDB uses a different name for that variable and has no `GROUPING()` with `WITH ROLLUP`; the code in this repository follows MySQL 8 syntax. A `CHECK` violation's error code also differs (3819 in MySQL, 4025 in MariaDB), so the lesson uses a generic handler.

## Requirements

- MySQL 8.0 or later and the `mysql` client (MySQL Workbench or the MySQL extension for VS Code also work).
- A user allowed to create databases (for example `root`).

## How to use it

Run the lessons **in order**, because each one builds on the previous:

```bash
mysql -u root -p < 01-create-database/lesson.sql
mysql -u root -p < 02-tables/lesson.sql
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

## Other engines

Same lessons and same data on the other engines. Differences: [`../DIALECTS.md`](../DIALECTS.md).
