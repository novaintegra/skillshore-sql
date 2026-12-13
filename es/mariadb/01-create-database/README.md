# Lección 1: crear la base de datos

Creas `skillshore_shop`, la base de datos de una cafetería online que usamos en todas las lecciones.

**Motor:** MariaDB. Cada lección es un archivo `.sql` que se ejecuta en orden.

```bash
mariadb -u root -p < 01-create-database/lesson.sql
```

## Para practicar

1. Cambia el nombre de la base por otro y vuelve a ejecutar.
2. Consulta `SHOW DATABASES;` para ver todas las bases.
