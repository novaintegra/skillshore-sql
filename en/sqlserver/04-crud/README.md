# Lesson 4: CRUD

You load the shop data and practice `INSERT`, `SELECT`, `UPDATE` and `DELETE`, with `OUTPUT` and rules that protect the data.

**Run it only once:** the data is loaded here and the next lessons use it.

```bash
sqlcmd -S localhost -U sa -C -i 04-crud/lesson.sql
```

## Practice

1. Raise the price of every Bakery product by 10 %.
2. Try deleting customer 1. Why does it fail?
