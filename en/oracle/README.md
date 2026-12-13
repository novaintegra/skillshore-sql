# SQL from scratch with Oracle

Fifteen hands-on lessons on a single database: the `skillshore_shop` online shop. Each folder has a `lesson.sql` file and a `README.md` with exercises.

> **Untested:** these scripts were written following the Oracle documentation, but were not run on a real Oracle database. If you find an error, open an issue.

## Requirements

- Oracle Database 19c or later (Oracle Free or XE are free) and `sqlplus` (SQL Developer or SQLcl also work). The lessons assume Oracle Free (`FREEPDB1`); with XE 21c use `XEPDB1`.
- An administrator user (`system`) only for lesson 1; the other lessons use the `skillshore_shop` user (password `skillshore`, for practice only).

## How to use it

Run the lessons **in order**, because each one builds on the previous:

```bash
sqlplus system/<password>@localhost/FREEPDB1 @01-create-database/lesson.sql
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @02-tables/lesson.sql
# ...
```

Or all at once with `run-all` (see the scripts in this folder). This drops and recreates the `skillshore_shop` user.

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
