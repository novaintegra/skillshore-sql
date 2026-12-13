# Lesson 1: create the database

You create `skillshore_shop`, the online coffee-shop database used in every lesson.

**Engine:** PostgreSQL 14 or later (free). Each lesson is a `.sql` file you run in order.

```bash
psql -U postgres -f 01-create-database/lesson.sql
```

## Practice

1. Change the database name and run it again.
2. Run `SELECT datname FROM pg_database;` to list all databases.
