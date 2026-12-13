# SQL from scratch with PostgreSQL

Fifteen hands-on lessons on a single database: the `skillshore_shop` online shop. Each folder has a `lesson.sql` file and a `README.md` with exercises.

> Tested: all 15 lessons ran completely, in order, on PostgreSQL 16.

## Requirements

- PostgreSQL 14 or later and the `psql` tool (pgAdmin or the PostgreSQL extension for VS Code also work).
- A user allowed to create databases (`postgres` by default).

## How to use it

Run the lessons **in order**, because each one builds on the previous:

```bash
psql -U postgres -f 01-create-database/lesson.sql
psql -U postgres -f 02-tables/lesson.sql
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

## Other engines

Same lessons and same data on the other engines. Differences: [`../DIALECTS.md`](../DIALECTS.md).
