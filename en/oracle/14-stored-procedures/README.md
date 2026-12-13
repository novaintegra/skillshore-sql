# Lesson 14: functions and stored procedures

You create a function and a `place_order` procedure that checks stock, records the order and decrements inventory in a single transaction.

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @14-stored-procedures/lesson.sql
```

## Practice

1. Write a function that returns the total stock of a category.
2. Add a validation to the procedure: the customer must exist.
