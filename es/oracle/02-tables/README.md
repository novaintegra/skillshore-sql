# Lección 2: crear tablas

Defines las seis tablas de la tienda con tipos de dato, llaves primarias, valores por defecto y reglas (`CHECK`, `UNIQUE`, `NOT NULL`).

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @02-tables/lesson.sql
```

## Para practicar

1. Agrega una columna `birthday DATE` a `customers` con `ALTER TABLE`.
2. ¿Qué pasa si intentas guardar un producto con precio negativo? Pruébalo en la lección 4.
