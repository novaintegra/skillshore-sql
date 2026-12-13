# Lesson 8: JOIN

You join tables with `INNER`, `LEFT`, `RIGHT` and `FULL OUTER JOIN`, chain several joins and do a self join.

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @08-joins/lesson.sql
```

## Practice

1. List the products that were never sold (hint: `LEFT JOIN` with `order_items`).
2. What changes if you use `INNER JOIN` instead of `LEFT JOIN` in the second query?
