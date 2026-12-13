# Lesson 1: create the database

You create the `skillshore_shop` user (schema), the online coffee-shop "database" used in every lesson.

**Engine:** Oracle. Each lesson is a `.sql` file you run in order.

```bash
sqlplus system/<password>@localhost/FREEPDB1 @01-create-database/lesson.sql
```

## Practice

1. Change the database name and run it again.
2. Run `SELECT username FROM dba_users;` to list all users.
