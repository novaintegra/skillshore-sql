# Lesson 13: views

You save queries as views, use a materialized view and hide sensitive columns.

```bash
mariadb -u root -p < 13-views/lesson.sql
```

## Practice

1. Create a view with the low-stock products.
2. Add a new order and compare the normal view with the materialized one before refreshing.
