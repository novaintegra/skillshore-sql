# Lesson 1: create the database

You create `skillshore_shop`, the online coffee-shop database used in every lesson.

**Engine:** SQL Server. Each lesson is a `.sql` file you run in order.

```bash
sqlcmd -S localhost -U sa -C -i 01-create-database/lesson.sql
```

## Practice

1. Change the database name and run it again.
2. Run `SELECT name FROM sys.databases;` to list all databases.
