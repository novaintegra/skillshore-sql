# Lesson 5: indexes

You create indexes, read the execution plan with `EXPLAIN ANALYZE` and compare a query with and without an index on 200,000 rows.

```bash
psql -U postgres -f 05-indexes/lesson.sql
```

## Practice

1. Compare the `Execution Time` values before and after the index.
2. Create an index on `products (name)` and search a product by name.
