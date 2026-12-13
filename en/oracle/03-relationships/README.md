# Lesson 3: relationships

You connect tables with foreign keys: one to many, many to many (junction table) and self reference.

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @03-relationships/lesson.sql
```

```text
categories 1 ──< products >──< order_items >── orders >── 1 customers
employees (manager_id → employees)
```

## Practice

1. Draw the six-table diagram on paper before moving on.
2. Remove `ON DELETE CASCADE` and think about what would happen when deleting an order.
