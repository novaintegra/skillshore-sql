# Lección 8: JOIN

Unes tablas con `INNER`, `LEFT`, `RIGHT` y `FULL OUTER JOIN`, haces joins de varias tablas y una autounión.

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @08-joins/lesson.sql
```

## Para practicar

1. Lista los productos que nunca se han vendido (pista: `LEFT JOIN` con `order_items`).
2. ¿Qué cambia si usas `INNER JOIN` en lugar de `LEFT JOIN` en la segunda consulta?
