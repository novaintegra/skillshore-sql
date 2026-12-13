# Lección 1: crear la base de datos

Creas `skillshore_shop`, la base de datos de una cafetería online que usamos en todas las lecciones.

**Motor:** PostgreSQL 14 o superior (gratuito). Cada lección es un archivo `.sql` que se ejecuta en orden.

```bash
psql -U postgres -f 01-create-database/lesson.sql
```

## Para practicar

1. Cambia el nombre de la base por otro y vuelve a ejecutar.
2. Consulta `SELECT datname FROM pg_database;` para ver todas las bases.
