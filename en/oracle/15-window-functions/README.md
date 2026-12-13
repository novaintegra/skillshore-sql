# Lesson 15: window functions

You number and rank rows with `ROW_NUMBER`, `RANK` and `DENSE_RANK`, restart the calculation with `PARTITION BY`, compute running totals and compare with the previous row using `LAG` and `LEAD`.

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @15-window-functions/lesson.sql
```

It is the next step after CTEs (lesson 12) and grouping (lesson 9): `GROUP BY` summarizes rows; a window function calculates without summarizing them.

## Practice

1. Show each customer's second order instead of the first.
2. Calculate the difference between each order's total and the same customer's previous order.
3. Change `NTILE(4)` to `NTILE(2)` and explain which groups you get.
