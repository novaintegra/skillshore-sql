# Lesson 2: create tables

You define the shop's six tables with data types, primary keys, defaults and rules (`CHECK`, `UNIQUE`, `NOT NULL`).

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @02-tables/lesson.sql
```

## Practice

1. Add a `birthday DATE` column to `customers` with `ALTER TABLE`.
2. What happens if you store a product with a negative price? Try it in lesson 4.
